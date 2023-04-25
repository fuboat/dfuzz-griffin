# syntax = docker/dockerfile:1.2

# This docker file is to compile oceanbase with afl++

FROM griffin_base AS oceanbase_src
RUN git clone --depth 1 --branch v4.1.0_CE_BETA \
    https://github.com/oceanbase/oceanbase.git /root/oceanbase

FROM griffin_base AS griffin_oceanbase_base
COPY --from=oceanbase_src /root/oceanbase /root/oceanbase

RUN apt install rpm2cpio -y
RUN apt install cpio -y

RUN ln -s /usr/lib/x86_64-linux-gnu/libtinfo.so /usr/lib/x86_64-linux-gnu/libtinfo.so.5

WORKDIR /root/oceanbase

RUN ./build.sh --init

FROM griffin_oceanbase_base AS griffin_oceanbase_original

WORKDIR /root/bin_original
RUN /root/oceanbase/deps/3rd/usr/local/oceanbase/devtools/bin/cmake \
    /root/oceanbase -DCMAKE_BUILD_TYPE=RelWithDebInfo -DOB_USE_LLD=ON
RUN make -j10

FROM griffin_oceanbase_base AS griffin_oceanbase_aflpp

# disable the compiler setting.
RUN sed -i 's/set(CMAKE_C_COMPILER/#/'      /root/oceanbase/cmake/Env.cmake
RUN sed -i 's/set(CMAKE_CXX_COMPILER/#/'    /root/oceanbase/cmake/Env.cmake

WORKDIR /root/AFLplusplus/
RUN make clean
RUN PATH=/root/oceanbase/deps/3rd/usr/local/oceanbase/devtools/bin:$PATH \
    CC=clang \
    CXX=clang++ \
    LLVM_CONFIG=llvm-config \
    LD=lld \
    CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" \
    CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" \
    make -j10 
WORKDIR /root/bin_aflpp
RUN /root/oceanbase/deps/3rd/usr/local/oceanbase/devtools/bin/cmake \
    -DCMAKE_C_COMPILER=/root/AFLplusplus/afl-clang-fast \
    -DCMAKE_CXX_COMPILER=/root/AFLplusplus/afl-clang-fast++ \
    /root/oceanbase -DCMAKE_BUILD_TYPE=RelWithDebInfo -DOB_USE_LLD=ON
RUN AFL_IGNORE_PROBLEMS=1 make oceanbase_static -j10

FROM oceanbase/oceanbase-ce:4.1.0.0 AS oceanbase_plat
RUN yum install centos-release-scl -y
RUN yum install devtoolset-8-gcc devtoolset-8-gcc-c++ devtoolset-8-make -y
RUN yum install -y wget
RUN yum install -y python3 bison
RUN wget http://ftp.gnu.org/gnu/libc/glibc-2.31.tar.gz
RUN tar -xf glibc-2.31.tar.gz

WORKDIR /root/glibc-2.31/build 
RUN echo "bash -c '../configure --prefix=/usr'" | scl enable devtoolset-8 -
RUN echo "bash -c 'make -j10'" | scl enable devtoolset-8 -
RUN echo "bash -c 'make install'" | scl enable devtoolset-8 -

FROM griffin_oceanbase_base AS griffin_oceanbase

COPY --from=griffin_oceanbase_original  /root/bin_original  /root/bin_original
COPY --from=griffin_oceanbase_aflpp     /root/bin_aflpp     /root/bin_aflpp
COPY --from=oceanbase_plat              /                   /root/oceanbase_plat

RUN echo -e '#!/bin/bash\n/root/AFLplusplus/afl-clang-fast++ -Wl,--gc-sections "$@"' > /MY_CXX.sh
RUN echo -e '#!/bin/bash\n/root/AFLplusplus/afl-clang-fast   -Wl,--gc-sections "$@"' > /MY_CC.sh

RUN rm /root/oceanbase/deps/3rd/usr/local/oceanbase/devtools/bin/clang
RUN rm /root/oceanbase/deps/3rd/usr/local/oceanbase/devtools/bin/clang++

RUN ln -s /MY_CC.sh     /root/oceanbase/deps/3rd/usr/local/oceanbase/devtools/bin/clang 
RUN ln -s /MY_CXX.sh    /root/oceanbase/deps/3rd/usr/local/oceanbase/devtools/bin/clang++

WORKDIR /root/bin_original
RUN rm ./src/observer/observer
RUN cp /root/bin_aflpp/src/observer/liboceanbase_static.a /root/bin_original/src/observer/liboceanbase_static.a

RUN chmod u+x /MY_CC.sh /MY_CXX.sh 

RUN make -j10

WORKDIR /root/

RUN apt update 
RUN apt -y install net-tools

RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales

WORKDIR /root/

COPY libraries      /workspace/libraries
COPY configs        /workspace/configs
COPY scripts        /workspace/scripts

COPY --from=griffin_base_ex     /workspace      /workspace

ENV GRIFFIN_CONTAINER=1

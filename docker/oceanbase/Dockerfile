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
COPY scripts/patch_oceanbase_build.sh /root/patch_oceanbase_build.sh
RUN chmod u+x /root/patch_oceanbase_build.sh
RUN /root/patch_oceanbase_build.sh /root/oceanbase

FROM griffin_oceanbase_base AS griffin_oceanbase_original

WORKDIR /root/bin_original
RUN /root/oceanbase/deps/3rd/usr/local/oceanbase/devtools/bin/cmake \
    /root/oceanbase -DCMAKE_BUILD_TYPE=RelWithDebInfo -DOB_USE_LLD=OFF
RUN make observer -j10

FROM griffin_oceanbase_original AS griffin_oceanbase_aflpp

# disable the compiler setting.
RUN sed -i 's/set(CMAKE_C_COMPILER/#/'      /root/oceanbase/cmake/Env.cmake
RUN sed -i 's/set(CMAKE_CXX_COMPILER/#/'    /root/oceanbase/cmake/Env.cmake
RUN sed -i 's/-Wno-overflow/-Wno-overflow -Wno-compound-token-split-by-macro/' /root/oceanbase/deps/oblib/src/CMakeLists.txt

WORKDIR /root/bin_aflpp
RUN /root/oceanbase/deps/3rd/usr/local/oceanbase/devtools/bin/cmake \
    -DCMAKE_C_COMPILER=/root/AFLplusplus/afl-clang-fast \
    -DCMAKE_CXX_COMPILER=/root/AFLplusplus/afl-clang-fast++ \
    /root/oceanbase -DCMAKE_BUILD_TYPE=RelWithDebInfo -DOB_USE_LLD=OFF
RUN AFL_IGNORE_PROBLEMS=1 make oceanbase_static -j10

FROM oceanbase/oceanbase-ce:4.1.0.0 AS oceanbase_plat
RUN set -eux; \
    sed -i 's|^mirrorlist=|#mirrorlist=|g' /etc/yum.repos.d/CentOS-Base.repo; \
    sed -i 's|^#baseurl=http://mirror.centos.org/centos/\$releasever/os/\$basearch/|baseurl=https://mirrors.aliyun.com/centos/7/os/\$basearch/|g' /etc/yum.repos.d/CentOS-Base.repo; \
    sed -i 's|^#baseurl=http://mirror.centos.org/centos/\$releasever/updates/\$basearch/|baseurl=https://mirrors.aliyun.com/centos/7/updates/\$basearch/|g' /etc/yum.repos.d/CentOS-Base.repo; \
    sed -i 's|^#baseurl=http://mirror.centos.org/centos/\$releasever/extras/\$basearch/|baseurl=https://mirrors.aliyun.com/centos/7/extras/\$basearch/|g' /etc/yum.repos.d/CentOS-Base.repo; \
    yum install -y yum-utils centos-release-scl; \
    sed -i 's|^mirrorlist=|#mirrorlist=|g' /etc/yum.repos.d/CentOS-SCLo-scl-rh.repo /etc/yum.repos.d/CentOS-SCLo-scl.repo; \
    sed -i 's|^#baseurl=http://mirror.centos.org/centos/7/sclo/\$basearch/rh/|baseurl=https://mirrors.aliyun.com/centos/7/sclo/\$basearch/rh/|g' /etc/yum.repos.d/CentOS-SCLo-scl-rh.repo; \
    sed -i 's|^# baseurl=http://mirror.centos.org/centos/7/sclo/\$basearch/sclo/|baseurl=https://mirrors.aliyun.com/centos/7/sclo/\$basearch/sclo/|g' /etc/yum.repos.d/CentOS-SCLo-scl.repo; \
    yum install -y devtoolset-8-gcc devtoolset-8-gcc-c++ devtoolset-8-make; \
    yum install -y wget python3 bison; \
    yum clean all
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

RUN make observer -j10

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

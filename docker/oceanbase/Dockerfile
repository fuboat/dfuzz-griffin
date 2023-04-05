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
    /root/oceanbase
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
    /root/oceanbase
RUN make -j10

FROM griffin_oceanbase_base AS griffin_oceanbase

COPY --from=griffin_oceanbase_original  /root/bin_original  /root/bin_original
COPY --from=griffin_oceanbase_aflpp     /root/bin_aflpp     /root/bin_aflpp

WORKDIR /root/
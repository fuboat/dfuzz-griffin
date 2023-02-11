# syntax = docker/dockerfile:1.2
FROM ubuntu:20.04 AS ubuntu_with_git

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update

RUN apt -y install git

FROM ubuntu_with_git AS aflpp_src
RUN git clone --depth 1 --branch 4.00c             \
    https://github.com/AFLplusplus/AFLplusplus.git           /root/AFLplusplus

FROM ubuntu_with_git AS griffin_base
RUN apt   update
RUN apt -y install clang
RUN apt -y install make
RUN apt -y install libboost-serialization-dev
RUN apt -y install libboost-regex-dev
RUN apt -y install libboost-program-options-dev
RUN apt -y install g++
RUN apt -y install wget
RUN apt -y install lsb-release software-properties-common
RUN apt -y install cmake
RUN apt -y install libsqlite3-dev
RUN apt -y install autoconf
RUN apt -y install autoconf-archive
RUN apt -y install build-essential
RUN apt -y install emacs
RUN apt -y install unixodbc
RUN apt -y install unixodbc-dev

WORKDIR /root/
RUN wget https://apt.llvm.org/llvm.sh
RUN chmod +x llvm.sh
RUN /root/llvm.sh 12

COPY --from=aflpp_src /root/AFLplusplus /root/AFLplusplus
# AFLplusplus
####################################
# AFLplusplus. Release version.    #
####################################
WORKDIR /root/AFLplusplus
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make

RUN cp /root/AFLplusplus /root/AFLplusplus-LEGO -r

####################################
# build afl-compiler-rt.o FOR LEGO.#
####################################

WORKDIR /root/AFLplusplus-LEGO/instrumentation
RUN (echo "#include <stdint.h>"; \
    echo "extern uint32_t LEGO_custom_map_size;"; \
    echo "static uint32_t __afl_final_loc_fake;"; \
    cat afl-compiler-rt.o.c) \
    > afl-compiler-rt.LEGO.o.c
RUN cp afl-compiler-rt.LEGO.o.c afl-compiler-rt.o.c
RUN sed -i "s/++__afl_final_loc/((__afl_final_loc=LEGO_custom_map_size),++__afl_final_loc_fake)/g" afl-compiler-rt.o.c

WORKDIR /root/AFLplusplus-LEGO
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 make -f GNUmakefile.llvm afl-compiler-rt.o

WORKDIR /root
WORKDIR /workspace/

COPY binaries       /workspace/binaries
COPY libraries      /workspace/libraries
COPY scripts        /workspace/scripts

WORKDIR /workspace/binaries/AFLplusplus_modified
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make
WORKDIR /root/

ENV GRIFFIN_CONTAINER=1

FROM griffin_base AS griffin_base_ex

COPY binaries       /workspace/binaries
COPY libraries      /workspace/libraries
COPY scripts        /workspace/scripts
COPY configs        /workspace/configs
COPY bld_griffin    /wrokspace/bld_griffin
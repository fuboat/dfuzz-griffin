# syntax = docker/dockerfile:1.2
FROM ubuntu:jammy-20250730 AS ubuntu_with_git

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update

RUN apt -y install git

FROM ubuntu_with_git AS aflpp_src
RUN git clone --depth 1 --branch 4.00c             \
    https://github.com/AFLplusplus/AFLplusplus.git           /root/AFLplusplus

FROM ubuntu_with_git AS griffin_base
COPY configs/sources-22.04.list /etc/apt/sources.list
RUN apt   update
RUN apt -y install clang
RUN apt -y install make
RUN apt -y install g++
RUN apt -y install wget
RUN apt -y install lsb-release software-properties-common
RUN apt -y install cmake
RUN apt -y install pkg-config
RUN apt -y install libsqlite3-dev
RUN apt -y install autoconf
RUN apt -y install autoconf-archive
RUN apt -y install build-essential
RUN apt -y install emacs
RUN apt -y install unixodbc
RUN apt -y install unixodbc-dev
RUN apt -y install libpq-dev
RUN apt -y install postgresql-server-dev-all
RUN cp /usr/include/postgresql/* /usr/include/ -r
RUN apt -y install logrotate
RUN apt -y install libssl-dev
RUN apt -y install unixodbc
RUN apt -y install unixodbc-dev
RUN apt -y install libpq-dev
RUN apt -y install libssl-dev
RUN apt -y install postgresql-client
RUN apt -y install locales
RUN apt -y install libz-dev
RUN apt -y install bison
RUN apt -y install flex
RUN apt -y install tmux gdb fish emacs
RUN apt -y install psmisc
RUN apt -y install libmysqlclient-dev
RUN apt -y install libpq-dev
RUN apt -y install sudo
RUN apt -y install gcc-9-plugin-dev
RUN apt -y install python3
RUN apt -y install openjdk-8-jre openjdk-8-jdk
RUN apt -y install maven
RUN apt -y install vim
RUN apt -y install libyaml-cpp-dev
RUN apt -y install libjemalloc-dev
RUN apt -y install python3-dev
RUN add-apt-repository ppa:mhier/libboost-latest
RUN apt update
RUN apt -y install libboost1.81-all-dev
RUN apt -y install clang-12 lld-12 lldb-12 llvm-12-dev libomp-12-dev libc++-12-dev libc++abi-12-dev libclang-common-12-dev libclang-12-dev libclang-cpp12-dev liblldb-12-dev libunwind-12-dev

WORKDIR /root/

## OLD VERSION
# RUN wget https://apt.llvm.org/llvm.sh
# RUN chmod +x llvm.sh
# RUN apt update
# RUN /root/llvm.sh 12

COPY --from=aflpp_src /root/AFLplusplus /root/AFLplusplus
# AFLplusplus
####################################
# AFLplusplus. Release version.    #
####################################
WORKDIR /root/AFLplusplus
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make gcc_plugin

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

WORKDIR /root/

FROM griffin_base AS griffin_base_ex

COPY binaries       /workspace/binaries
WORKDIR /workspace/binaries/AFLplusplus_modified
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make
WORKDIR /root/

COPY libraries              /workspace/libraries
COPY scripts                /workspace/scripts
COPY configs                /workspace/configs
COPY bld_griffin            /workspace/bld_griffin
COPY bld_griffin_dynamic    /workspace/bld_griffin_dynamic

RUN chmod -R 777    /workspace/

RUN apt -y install libre2-dev

ENV GRIFFIN_CONTAINER=1

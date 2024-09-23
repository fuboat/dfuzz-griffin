# syntax = docker/dockerfile:1.2
FROM ubuntu:20.04 AS builder_base

ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /root/

RUN apt update
RUN apt -y install git
RUN apt -y install clang
RUN apt -y install make
RUN apt -y install libboost-serialization-dev
RUN apt -y install libboost-regex-dev
RUN apt -y install g++
RUN apt -y install wget
RUN apt -y install lsb-release software-properties-common
RUN apt -y install libboost-program-options-dev
RUN apt -y install curl
RUN apt -y install tmux fish unixodbc-dev unixodbc
RUN apt -y install nasm yasm

# RUN apt -y install cmake
RUN echo "check_certificate = off" >> /root/.wgetrc

RUN printf '#!/bin/sh\n$MY_CXX "$@"\n'  > /my-c++
RUN printf '#!/bin/sh\n$MY_CC "$@"\n'   > /my-cc
RUN chmod 777 /my-c++
RUN chmod 777 /my-cc
ENV MY_CC=/usr/bin/clang-15 MY_CXX=/usr/bin/clang++-15

RUN apt -y install git ccache python3
RUN apt -y install python3-pip
RUN pip3 install cmake ninja

RUN wget https://apt.llvm.org/llvm.sh
RUN chmod +x llvm.sh
RUN ./llvm.sh 15

WORKDIR /root/

RUN git clone https://github.com/AFLplusplus/AFLplusplus.git \
    --depth 1 --branch 4.07c /root/AFLplusplus-LLVM15

WORKDIR /root/AFLplusplus-LLVM15
#################################################################
## Disable random in AFL++ instrumentation.                     #
## Clickhouse binary bans random.                               #
#################################################################
RUN sed "s/R(100)/0/" -i /root/AFLplusplus-LLVM15/instrumentation/afl-compiler-rt.o.c

#################################################################

#################################################################

RUN CC=clang-15 CXX=clang++-15 LLVM_CONFIG=llvm-config-15 LD=lld-15 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make -j20

ENTRYPOINT bash
WORKDIR /root

FROM builder_base AS griffin_clickhouse_base

RUN git clone https://github.com/ClickHouse/ClickHouse.git   /root/clickhouse
WORKDIR /root/clickhouse

##################################################################
## Choose the version that we want to test                       #
##################################################################

RUN git checkout tags/v23.6.2.18-stable
RUN git submodule update --init

WORKDIR /root/clickhouse

##################################################################
## Modify the configure files to allow 3rd-party instrumentation #
##################################################################

RUN sed -i "s/dlopen/dlopen_hack/"      programs/main.cpp
RUN sed -i "s/dlmopen/dlmopen_hack/"    programs/main.cpp
RUN sed -i "s/dlclose/dlclose_hack/"    programs/main.cpp
RUN sed -i "s/dlerror/dlerror_hack/"    programs/main.cpp
RUN sed -i "s/add_warning(frame-larger-than=65536)/# add_warning(frame-larger-than=65536)/" \
    /root/clickhouse/cmake/warnings.cmake

FROM griffin_clickhouse_base AS griffin_clickhouse

##################################################################
## We use the default cmake configure here. You can change it if #
## you want.                                                     #                                  
##################################################################

WORKDIR /root/bld_aflppinst

RUN CC=/my-cc CXX=/my-c++ cmake /root/clickhouse
RUN sed -i "s/\(ENABLE.*:.*=\)ON/\1OFF/" CMakeCache.txt
RUN sed -i "s/\(\(ENABLE_CLICKHOUSE_SERVER\|\
ENABLE_COLORED_BUILD\|\
ENABLE_CLICKHOUSE_INSTALL\|\
LLVM_ENABLE_THREADS\|\
LLVM_ENABLE_UNWIND_TABLES\|\
ENABLE_FIU\):BOOL=\)OFF/\1ON/" CMakeCache.txt
RUN sed -i "s/^CMAKE_BUILD_TYPE:STRING.*\$/CMAKE_BUILD_TYPE:STRING=RelWithDebInfo/" ./CMakeCache.txt
RUN sed -i "s/^LLVM_ENABLE_LTO:STRING.*\$/LLVM_ENABLE_LTO:STRING=Full/" ./CMakeCache.txt
RUN echo "ENABLE_THINLTO:BOOL=OFF" >> ./CMakeCache.txt

# ##################################################################
# #                                                                #
# ##################################################################

RUN cp -r /root/bld_aflppinst  /root/bld_cmake_but_not_ninja_yet
# RUN ninja -j60

# RUN cp /root/bld_aflppinst/programs/clickhouse /clickhouse_original

# ## reset old build
# RUN rm -rf ./src
# RUN cp /root/bld_cmake_but_not_ninja_yet/src/ ./ -r

# ## set allowlist to avoid too large instrumentation
# RUN for x in $(find /root/clickhouse/src/ -name "*.cpp"); do echo $(basename $x); done > /allowlist.txt

# WORKDIR /root/bld_aflppinst

# #################################################################
# # Instrument binary with AFL++ 4.04c                            #
# #################################################################

# # RUN AFL_LLVM_DOCUMENT_IDS=/document_ids.txt \
# #     AFL_LLVM_ALLOWLIST=/allowlist.txt \
# #     MY_CC=/root/AFLplusplus-LLVM15/afl-clang-lto \
# #     MY_CXX=/root/AFLplusplus-LLVM15/afl-clang-lto++ ninja -j60 || true

# RUN AFL_LLVM_ALLOWLIST=/allowlist.txt \
#     MY_CC=/root/AFLplusplus-LLVM15/afl-clang-fast \
#     MY_CXX=/root/AFLplusplus-LLVM15/afl-clang-fast++ ninja -j60

# #################################################################

# #################################################################


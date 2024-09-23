# syntax = docker/dockerfile:1.2

# This docker file is to compile virtuso with afl++

FROM griffin_base AS virtuoso_src
RUN git clone https://github.com/openlink/virtuoso-opensource.git /root/virtuoso --depth 1
# WORKDIR /root/virtuoso
# RUN git checkout 2bbd7e0
# WORKDIR /root/

FROM griffin_base AS griffin_virtuoso_base
COPY --from=virtuoso_src    /root/virtuoso  /root/virtuoso

RUN apt -y install libssl-dev
RUN apt -y install gawk gperf
RUN apt -y install net-tools

WORKDIR /root/virtuoso
RUN ./autogen.sh

COPY configs/function_src_list.txt /function_src_list.txt
ENV AFL_LLVM_ALLOWLIST=/function_src_list.txt

FROM griffin_virtuoso_base AS griffin_virtuoso_original
WORKDIR /root/virtuoso
RUN CC=clang-12 CXX=clang++-12 CFLAGS="-O2 -m64 -g" /root/virtuoso/configure --with-debug
RUN make -j20

FROM griffin_virtuoso_base AS griffin_virtuoso_aflpp

WORKDIR /root/virtuoso
RUN CFLAGS="-O2 -m64 -g" \
CC=/root/AFLplusplus/afl-clang-fast \
CXX=/root/AFLplusplus/afl-clang-fast++ \
/root/virtuoso/configure --with-debug
RUN make -j10

FROM griffin_virtuoso_base AS griffin_virtuoso

# COPY --from=griffin_virtuoso_original /root/bld_original /root/bld_original
# COPY --from=griffin_virtuoso_aflpp    /root/bld_aflpp    /root/bld_aflpp
COPY --from=griffin_virtuoso_aflpp    /root/virtuoso/    /root/virtuoso/
COPY --from=griffin_virtuoso_original /root/virtuoso/    /root/virtuoso-original/

WORKDIR /root/virtuoso
RUN make install

WORKDIR /root/

COPY .                          /workspace/

RUN apt update
RUN apt -y install libyaml-cpp-dev

COPY --from=griffin_base_ex     /workspace      /workspace
ENV GRIFFIN_CONTAINER=1

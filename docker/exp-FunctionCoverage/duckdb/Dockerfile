# syntax = docker/dockerfile:1.2

# This docker file is to compile duckdb with afl++

FROM griffin_base AS duckdb_src
RUN git clone --depth 1 --branch v0.10.1      \
    https://github.com/duckdb/duckdb.git                     /root/duckdb

FROM griffin_base AS griffin_duckdb_base

RUN apt update
RUN apt -y install tmux
RUN apt -y install gdb
RUN apt -y install fish 
RUN apt -y install emacs
RUN apt -y install libpqxx-dev

COPY --from=duckdb_src /root/duckdb /root/duckdb

COPY configs/function_src_list.txt /function_src_list.txt
ENV AFL_LLVM_ALLOWLIST=/function_src_list.txt

FROM griffin_duckdb_base AS griffin_duckdb_original
WORKDIR /root/duckdb/
WORKDIR /root/bld_original
RUN CC=clang-12 CXX=clang++-12 \
    cmake /root/duckdb/ -DCMAKE_BUILD_TYPE=RelWithDebInfo -DENABLE_SANITIZER=OFF -DENABLE_UBSAN=OFF -DBUILD_ODBC_DRIVER=ON
RUN make install DESTDIR=/root/bin_original -j20

FROM griffin_duckdb_base AS griffin_duckdb_aflpp
WORKDIR /root/duckdb
WORKDIR /root/bld_aflpp
RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
    cmake /root/duckdb/ -DCMAKE_BUILD_TYPE=RelWithDebInfo -DENABLE_SANITIZER=OFF -DENABLE_UBSAN=OFF -DBUILD_JEMALLOC_EXTENSION=OFF -DBUILD_ODBC_DRIVER=ON
RUN make install DESTDIR=/root/bin_aflpp -j20

FROM griffin_duckdb_base AS griffin_duckdb 
COPY --from=griffin_duckdb_original /root/bld_original   /root/bld_original
COPY --from=griffin_duckdb_original /root/bin_original   /root/bin_original
COPY --from=griffin_duckdb_aflpp    /root/bld_aflpp      /root/bld_aflpp
COPY --from=griffin_duckdb_aflpp    /root/bin_aflpp      /root/bin_aflpp

RUN apt update
RUN apt -y install libyaml-cpp-dev

COPY --from=griffin_base_ex     /workspace      /workspace

COPY configs    /workspace/configs
COPY scripts    /workspace/scripts

ENV GRIFFIN_CONTAINER=1

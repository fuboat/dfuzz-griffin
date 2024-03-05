# syntax = docker/dockerfile:1.2

# This docker file is to compile monetdb with afl++

FROM griffin_base AS monetdb_src
RUN git clone --depth 1 --branch Dec2023_root \
https://github.com/MonetDB/MonetDB.git /root/monetdb

FROM griffin_base AS griffin_monetdb_base

COPY --from=monetdb_src /root/monetdb /root/monetdb

FROM griffin_monetdb_base AS griffin_monetdb_original
WORKDIR /root/bld_original
RUN CC=clang-12 \
    CXX=clang++-12 \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    cmake /root/monetdb -DCMAKE_BUILD_TYPE=RelWithDebInfo -DODBC=1
RUN make -j20 
RUN make install DESTDIR=/root/bin_original

FROM griffin_monetdb_base AS griffin_monetdb_aflpp
WORKDIR /root/bld_aflpp
RUN CC=/root/AFLplusplus/afl-clang-fast \
    CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    cmake /root/monetdb -DCMAKE_BUILD_TYPE=RelWithDebInfo
RUN make -j20 
RUN make install DESTDIR=/root/bin_aflpp

FROM griffin_monetdb_base AS griffin_monetdb 
WORKDIR /root/

RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales

COPY --from=griffin_monetdb_original /root/bld_original /root/bld_original
COPY --from=griffin_monetdb_original /root/bin_original /root/bin_original
COPY --from=griffin_monetdb_aflpp    /root/bld_aflpp    /root/bld_aflpp
COPY --from=griffin_monetdb_aflpp    /root/bin_aflpp    /root/bin_aflpp

COPY scripts        /workspace/scripts
COPY configs        /workspace/configs

RUN apt update
RUN apt -y install libyaml-cpp-dev

COPY --from=griffin_base_ex     /workspace      /workspace

ENV GRIFFIN_CONTAINER=1

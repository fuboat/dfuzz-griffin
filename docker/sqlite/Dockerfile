# syntax = docker/dockerfile:1.2

# This docker file is to compile sqlite with afl++

FROM griffin_base AS sqlite_src
RUN git clone --depth 1 --branch version-3.44.1 https://github.com/sqlite/sqlite.git /root/sqlite 

FROM griffin_base AS griffin_sqlite_base

COPY --from=sqlite_src /root/sqlite /root/sqlite

RUN apt install -y tcl tcl-dev
RUN apt install -y libreadline-dev

FROM griffin_sqlite_base AS griffin_sqlite_original
WORKDIR /root/bld_original
RUN CFLAGS="-O2 -DDEBUG" CXXFLAGS="-O2 -DDEBUG" CC=clang-12 CXX=clang++-12 \
    /root/sqlite/configure --enable-tempstore --enable-memsys5 --enable-memsys3 --enable-fts3 --enable-fts4 --enable-fts5 --enable-update-limit --enable-geopoly --enable-rtree --enable-session --enable-debug --enable-editline --enable-all
RUN make install -j20 DESTDIR=/root/bin_original

FROM griffin_sqlite_base AS griffin_sqlite_aflpp
WORKDIR /root/bld_aflpp
RUN CFLAGS="-O2 -DDEBUG" CXXFLAGS="-O2 -DDEBUG" \
    CC=/root/AFLplusplus/afl-clang-fast \
    CXX=/root/AFLplusplus/afl-clang-fast++ \
    /root/sqlite/configure --enable-tempstore --enable-memsys5 --enable-memsys3 --enable-fts3 --enable-fts4 --enable-fts5 --enable-update-limit --enable-geopoly --enable-rtree --enable-session --enable-debug --enable-editline --enable-all
RUN make install -j20 DESTDIR=/root/bin_aflpp

FROM griffin_sqlite_base AS griffin_sqlite

WORKDIR /root/

COPY --from=griffin_sqlite_original /root/bld_original /root/bld_original
COPY --from=griffin_sqlite_original /root/bin_original /root/bin_original
COPY --from=griffin_sqlite_aflpp    /root/bld_aflpp    /root/bld_aflpp
COPY --from=griffin_sqlite_aflpp    /root/bin_aflpp    /root/bin_aflpp

COPY scripts        /workspace/scripts
COPY configs        /workspace/configs

COPY --from=griffin_base_ex     /workspace      /workspace

ENV GRIFFIN_CONTAINER=1

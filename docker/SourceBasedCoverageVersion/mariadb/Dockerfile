# syntax = docker/dockerfile:1.2

# This docker file is to compile mysql with afl++

FROM griffin_base AS mariadb_src
RUN git clone --depth 1 --branch mariadb-11.2.1 \
    https://github.com/MariaDB/server.git                /root/mariadb

FROM griffin_base AS griffin_mariadb_base

COPY --from=mariadb_src /root/mariadb /root/mariadb
RUN apt -y install gnutls-dev
RUN apt -y install bison
RUN apt -y install flex
RUN apt -y install psmisc
RUN apt -y install net-tools
RUN apt -y install libmysqlclient-dev

FROM griffin_mariadb_base AS griffin_mariadb_original

WORKDIR /root/bld_original
RUN CC=clang-12 \
    CXX=clang++-12 \
    cmake ../mariadb
RUN make install DESTDIR=/root/bin_original -j20

FROM griffin_mariadb_base AS griffin_mariadb_aflpp

WORKDIR /root/bld_aflpp
RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    cmake ../mariadb
RUN make -j20
RUN make install DESTDIR=/root/bin_aflpp -j20

FROM griffin_mariadb_base AS griffin_mariadb

RUN apt -y install openjdk-11-jdk

COPY --from=griffin_mariadb_original /root/mariadb      /root/mariadb
COPY --from=griffin_mariadb_original /root/bld_original /root/bld_original
COPY --from=griffin_mariadb_original /root/bin_original /root/bin_original
WORKDIR /root/bld_original
RUN make install -j20

RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales

WORKDIR /root/
COPY --from=griffin_mariadb_aflpp    /root/bld_aflpp    /root/bld_aflpp
COPY --from=griffin_mariadb_aflpp    /root/bin_aflpp    /root/bin_aflpp

RUN cp /root/bin_aflpp/usr/local/mysql/bin/mysqld /usr/local/mysql/bin/mysqld

WORKDIR /root/

COPY configs                    /workspace/configs
COPY libraries                  /workspace/libraries
COPY scripts                    /workspace/scripts

COPY --from=griffin_base_ex         /workspace      /workspace
COPY --from=griffin_tool_sqlancer   /root/sqlancer /root/sqlancer
COPY --from=griffin_coverage_common /workspace      /workspace

ENV GRIFFIN_CONTAINER=1
ENV LLVM_PROFILE_FILE="%c/root/default.profraw%p"

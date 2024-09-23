# syntax = docker/dockerfile:1.2

# This docker file is to compile cloudberrydb with afl++

FROM griffin_base AS cloudberrydb_src
RUN git clone --depth 1 --branch 1.6.0    \
    https://github.com/cloudberrydb/cloudberrydb.git                /root/cloudberrydb

FROM griffin_base AS griffin_cloudberrydb_base

COPY --from=cloudberrydb_src /root/cloudberrydb /root/cloudberrydb

RUN apt update
RUN apt -y install libzstd-dev pkg-config libreadline-dev \
    libapr1-dev libcurl4-openssl-dev libbz2-dev libxerces-c-dev libkrb5-dev \
    libperl-dev gcc-10 g++-10

WORKDIR /root/cloudberrydb
RUN CC=gcc-10 CXX=g++-10 ./configure --with-perl --with-python --with-libxml --with-gssapi --prefix=/usr/local/cloudberrydb
RUN make -j30
RUN make install
RUN mkdir -p /home/postgres
RUN cp /root/cloudberrydb /home/postgres/ -r
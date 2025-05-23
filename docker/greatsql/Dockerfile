# syntax = docker/dockerfile:1.2

# This docker file is to compile mysql with afl++

FROM griffin_base AS greatsql_src
RUN git clone --depth 1 --branch GreatSQL-8.0.32-26 \
    https://github.com/GreatSQL/GreatSQL.git               /root/mysql-server

FROM griffin_base AS lego_greatsql_baby

COPY --from=greatsql_src /root/mysql-server /root/mysql-server

RUN apt update
RUN apt install -y wget libssl-dev
RUN apt install -y pkg-config
RUN apt install -y bison
RUN apt install -y libudev-dev
RUN apt install -y net-tools
RUN apt -y install tmux
RUN apt -y install emacs
RUN apt -y install fish
RUN apt -y install libmysqlclient-dev
RUN apt -y install locales
RUN apt -y install g++-10

RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales

WORKDIR /root/mysql-server
WORKDIR /root/bld_original
RUN CC=clang-12 \
    CXX=clang++-12 \
    cmake ../mysql-server -DDOWNLOAD_BOOST=1 -DWITH_BOOST=../boost
RUN make install DESTDIR=/root/bin_original -j20
RUN make install

FROM lego_greatsql_baby AS lego_greatsql_aflpp
WORKDIR /root/bld_aflpp

RUN { echo '#!/bin/bash'; echo 'clang++-12 "$@"'; } > /MY_CXX.sh
RUN { echo '#!/bin/bash'; echo 'clang-12   "$@"'; } > /MY_CC.sh
RUN chmod u+x /MY_CXX.sh /MY_CC.sh
RUN CC=/MY_CC.sh CXX=/MY_CXX.sh \
    CPPFLAGS="-Wno-error=inconsistent-missing-override" \
    cmake /root/mysql-server/ -DWITH_BOOST=../boost
RUN make GenDigestServerSource -j10
RUN { echo '#!/bin/bash'; echo '/root/AFLplusplus/afl-clang-fast++ "$@"'; } > /MY_CXX.sh
RUN { echo '#!/bin/bash'; echo '/root/AFLplusplus/afl-clang-fast   "$@"'; } > /MY_CC.sh
RUN make install DESTDIR=/root/bin_aflpp -j20

FROM lego_greatsql_baby AS griffin_greatsql

RUN apt update
RUN apt -y install cpulimit
RUN apt -y install python3-pip
RUN pip3 install sqlglot

COPY --from=lego_greatsql_aflpp    /root/bin_aflpp    /root/bin_aflpp

RUN cp -r /root/bin_original/usr/local/mysql        /usr/local/mysql
RUN cp    /root/bin_aflpp/usr/local/mysql/bin/mysqld /usr/local/mysql/bin/mysqld

WORKDIR /root/

COPY configs                    /workspace/configs
COPY libraries                  /workspace/libraries
COPY scripts                    /workspace/scripts

COPY --from=griffin_base_ex     /workspace      /workspace

ENV GRIFFIN_CONTAINER=1

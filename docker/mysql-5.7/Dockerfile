# syntax = docker/dockerfile:1.2

# This docker file is to compile mysql with afl++

FROM griffin_base AS mysql57_src
RUN git clone --depth 1 --branch mysql-5.7.32 \
    https://github.com/mysql/mysql-server.git                /root/mysql-server

FROM griffin_base AS lego_mysql57_baby

COPY --from=mysql57_src /root/mysql-server /root/mysql-server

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

RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales

WORKDIR /root/mysql-server
WORKDIR /root/bld_original
RUN CC=clang-12 \
    CXX=clang++-12 \
    cmake ../mysql-server -DDOWNLOAD_BOOST=1 -DWITH_BOOST=../boost
RUN make install DESTDIR=/root/bin_original -j20
RUN make install

##########################
# # original with asan
##########################
# FROM lego_mysql_baby AS lego_mysql_original_asan
# WORKDIR /root/bld_original_asan
# RUN CC=clang-12 \
#     CXX=clang++-12 \
#     cmake ../mysql-server -DWITH_BOOST=../boost -DWITH_ASAN=ON
# RUN make install DESTDIR=/root/bin_original_asan -j20

##########################
# # aflpp with asan
##########################
# FROM lego_mysql_baby AS lego_mysql_aflpp_asan
# WORKDIR /root/bld_aflpp_asan
# RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
#     CPPFLAGS="-Wno-error=inconsistent-missing-override" \
#     cmake ../mysql-server -DWITH_BOOST=../boost -DWITH_ASAN=ON
# RUN make install DESTDIR=/root/bin_aflpp_asan -j20

##########################
# # aflpp no asan
##########################

FROM lego_mysql57_baby AS lego_mysql57_aflpp
WORKDIR /root/bld_aflpp
# RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
#     CPPFLAGS="-Wno-error=inconsistent-missing-override" \
#     cmake ../mysql-server -DWITH_BOOST=../boost
# RUN make install DESTDIR=/root/bin_aflpp -j20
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

FROM lego_mysql57_baby AS griffin_mysql57
# COPY --from=lego_mysql_original_asan /root/bin_original_asan /root/bin_original_asan
# COPY --from=lego_mysql_aflpp_asan    /root/bin_aflpp_asan    /root/bin_aflpp_asan
COPY --from=lego_mysql57_aflpp    /root/bin_aflpp    /root/bin_aflpp

RUN cp -r /root/bin_original/usr/local/mysql        /usr/local/mysql
# RUN cp    /root/bin_aflpp_asan/usr/local/mysql/bin/mysqld /usr/local/mysql/bin/mysqld
RUN cp    /root/bin_aflpp/usr/local/mysql/bin/mysqld /usr/local/mysql/bin/mysqld

WORKDIR /root/

COPY --from=griffin_base_ex     /workspace        /workspace
COPY --from=griffin_build       /workspace/source /workspace/source

COPY configs                    /workspace/configs
COPY libraries                  /workspace/libraries
COPY scripts                    /workspace/scripts
COPY seeds_5.7.42/              /workspace/seeds

ENV GRIFFIN_CONTAINER=1

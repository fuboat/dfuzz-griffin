# syntax = docker/dockerfile:1.2

# This docker file is to compile mysql with afl++

FROM griffin_base AS mysql_src
RUN git clone --depth 1 --branch mysql-8.3.0 \
    https://github.com/mysql/mysql-server.git                /root/mysql-server

FROM griffin_base AS lego_mysql_baby

COPY --from=mysql_src /root/mysql-server /root/mysql-server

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

##########################
# # GCC with debug (optional)
##########################

FROM lego_mysql_baby AS lego_mysql_gcc_debug
WORKDIR /root/bld_original_gcc
RUN CC=gcc-10 \
    CXX=g++-10 \
    CFLAGS="-g -O2" \
    CXXFLAGS="-g -O2" \
    cmake ../mysql-server -DWITH_BOOST=../boost -DCMAKE_BUILD_TYPE=RelWithDebInfo
RUN make install DESTDIR=/root/bin_original_gcc -j60

##########################
# # original with asan (optional)
##########################
# FROM lego_mysql_baby AS lego_mysql_original_asan
# WORKDIR /root/bld_original_asan
# RUN CC=clang-12 \
#     CXX=clang++-12 \
#     cmake ../mysql-server -DWITH_BOOST=../boost -DWITH_ASAN=ON
# RUN make install DESTDIR=/root/bin_original_asan -j20

##########################
# # aflpp with asan (optional)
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

FROM lego_mysql_baby AS lego_mysql_aflpp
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

FROM lego_mysql_baby AS griffin_mysql

# The following copies are optional
COPY --from=lego_mysql_gcc_debug     /root/bld_original_gcc  /root/bld_original_gcc
COPY --from=lego_mysql_gcc_debug     /root/bin_original_gcc  /root/bin_original_gcc
# COPY --from=lego_mysql_original_asan /root/bin_original_asan /root/bin_original_asan
# COPY --from=lego_mysql_aflpp_asan    /root/bin_aflpp_asan    /root/bin_aflpp_asan

RUN apt update
RUN apt -y install cpulimit
RUN apt -y install python3-pip
RUN pip3 install sqlglot

COPY --from=lego_mysql_aflpp    /root/bin_aflpp    /root/bin_aflpp
COPY --from=lego_mysql_aflpp    /root/bld_aflpp    /root/bld_aflpp

WORKDIR /root/bld_aflpp
RUN make install -j20

# RUN cp -r /root/bin_original/usr/local/mysql        /usr/local/mysql
# RUN cp    /root/bin_aflpp_asan/usr/local/mysql/bin/mysqld /usr/local/mysql/bin/mysqld
# RUN cp    /root/bin_aflpp/usr/local/mysql/bin/mysqld /usr/local/mysql/bin/mysqld

WORKDIR /root/

COPY configs                    /workspace/configs
COPY libraries                  /workspace/libraries
COPY scripts                    /workspace/scripts

# 复制依赖库
COPY --from=griffin_base_ex     /usr/lib/x86_64-linux-gnu/ /usr/lib/x86_64-linux-gnu/
COPY --from=griffin_base_ex     /workspace      /workspace

ENV GRIFFIN_CONTAINER=1

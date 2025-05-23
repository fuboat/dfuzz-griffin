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

COPY configs/allowlist.txt /workspace/configs/allowlist.txt

#########################
# original with asan
#########################
FROM lego_mysql_baby AS lego_mysql_original_asan
WORKDIR /root/bld_original_asan
RUN CC=clang-12 \
    CXX=clang++-12 \
    cmake ../mysql-server -DWITH_BOOST=../boost -DWITH_ASAN=ON
RUN make install DESTDIR=/root/bin_original_asan -j20

#########################
# aflpp with asan
#########################
FROM lego_mysql_baby AS lego_mysql_aflpp_asan
WORKDIR /root/bld_aflpp_asan
RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
    CPPFLAGS="-Wno-error=inconsistent-missing-override -fsanitizer=address" \
    cmake ../mysql-server -DWITH_BOOST=../boost -DWITH_ASAN=ON
RUN AFL_LLVM_ALLOWLIST=/workspace/configs/allowlist.txt \
    make install DESTDIR=/root/bin_aflpp_asan -j20

FROM lego_mysql_baby AS griffin_mysql
COPY --from=lego_mysql_original_asan /root/bin_original_asan /root/bin_original_asan
COPY --from=lego_mysql_aflpp_asan    /root/bin_aflpp_asan    /root/bin_aflpp_asan
RUN ln -s /root/bin_aflpp_asan /root/bin_aflpp
RUN apt update
RUN apt -y install cpulimit
RUN apt -y install python3-pip
RUN pip3 install sqlglot

RUN cp -r /root/bin_original/usr/local/mysql         /usr/local/mysql
RUN cp    /root/bin_aflpp/usr/local/mysql/bin/mysqld /usr/local/mysql/bin/mysqld

WORKDIR /root/

COPY configs                    /workspace/configs
COPY libraries                  /workspace/libraries
COPY scripts                    /workspace/scripts

COPY --from=griffin_base_ex     /workspace      /workspace

ENV GRIFFIN_CONTAINER=1

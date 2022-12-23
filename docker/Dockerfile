# syntax = docker/dockerfile:1.2
FROM ubuntu:20.04 AS ubuntu_with_git

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update
RUN apt -y install git

FROM ubuntu_with_git AS aflpp_src
RUN git clone https://github.com/AFLplusplus/AFLplusplus.git /root/AFLplusplus

FROM ubuntu_with_git AS mysql_src
RUN git clone https://github.com/mysql/mysql-server.git      /root/mysql-server

FROM ubuntu_with_git AS shentong_bin
COPY files/ShenTong7.0.8_20220215_03_pack20211130_linux64_Alpha /root/shentong

FROM ubuntu_with_git AS comdb2_src
RUN git clone https://github.com/bloomberg/comdb2.git        /root/comdb2

FROM ubuntu_with_git AS mariadb_src
RUN git clone https://github.com/MariaDB/server.git          /root/mariadb

FROM ubuntu_with_git AS postgres_src
RUN git clone https://github.com/postgres/postgres.git       /root/postgres

FROM ubuntu_with_git AS sqlite_src
RUN git clone https://github.com/sqlite/sqlite.git           /root/sqlite

FROM ubuntu_with_git AS mongodb_src
RUN git clone https://github.com/mongodb/mongo.git           /root/mongodb

FROM ubuntu_with_git AS duckdb_src
RUN git clone https://github.com/duckdb/duckdb.git           /root/duckdb

FROM ubuntu_with_git AS tdengine_src
RUN git clone https://github.com/taosdata/TDengine.git       /root/tdengine

FROM ubuntu_with_git AS sqlancer_src
RUN git clone https://github.com/sqlancer/sqlancer.git       /root/sqlancer

FROM ubuntu_with_git AS squirrel_src
RUN git clone https://github.com/fuboat/Squirrel.git         /root/squirrel

FROM ubuntu_with_git AS afl_src
RUN git clone https://github.com/google/AFL.git              /root/afl
WORKDIR /root/afl
RUN sed -i  's/#define MAP_SIZE_POW2       16/#define MAP_SIZE_POW2       18/' config.h

FROM ubuntu_with_git AS sqlite_jdbc_src
RUN git clone https://github.com/xerial/sqlite-jdbc.git      /root/sqlite-jdbc

FROM ubuntu_with_git AS sqlsmith_bld
RUN git clone https://github.com/anse1/sqlsmith.git          /root/sqlsmith

WORKDIR /root/sqlsmith
RUN apt -y install build-essential
RUN apt -y install autoconf
RUN apt -y install autoconf-archive
RUN apt -y install libpqxx-dev
RUN apt -y install libboost-regex-dev
RUN apt -y install libsqlite3-dev
RUN autoreconf -i
RUN ./configure
RUN make

FROM ubuntu_with_git AS ubuntu_with_aflpp
RUN apt    update
RUN apt -y install clang
RUN apt -y install make
RUN apt -y install libboost-serialization-dev
RUN apt -y install libboost-regex-dev
RUN apt -y install g++
RUN apt -y install wget
RUN apt -y install lsb-release software-properties-common
RUN apt -y install libboost-program-options-dev
RUN apt -y install curl
WORKDIR /root/
RUN echo "check_certificate = off" >> /root/.wgetrc
RUN curl  https://apt.llvm.org/llvm.sh -L -k -o llvm.sh
RUN chmod u+x llvm.sh
# RUN touch /etc/apt/apt.conf
# RUN curl  https://apt.llvm.org/llvm-snapshot.gpg.key -Lk -o -
# RUN apt-key add -
RUN /root/llvm.sh 12

COPY --from=aflpp_src /root/AFLplusplus /root/AFLplusplus
# AFLplusplus
####################################
# AFLplusplus. Release version.    #
####################################
WORKDIR /root/AFLplusplus
RUN git checkout tags/4.00c
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make

RUN cp /root/AFLplusplus /root/AFLplusplus-LEGO -r

RUN apt -y install cmake

ENTRYPOINT bash

####################################
# build afl-compiler-rt.o FOR LEGO.#
####################################

WORKDIR /root/AFLplusplus-LEGO/instrumentation
RUN (echo "#include <stdint.h>"; \
    echo "extern uint32_t LEGO_custom_map_size;"; \
    echo "static uint32_t __afl_final_loc_fake;"; \
    cat afl-compiler-rt.o.c) \
    > afl-compiler-rt.LEGO.o.c
RUN cp afl-compiler-rt.LEGO.o.c afl-compiler-rt.o.c
RUN sed -i "s/++__afl_final_loc/((__afl_final_loc=LEGO_custom_map_size),++__afl_final_loc_fake)/g" afl-compiler-rt.o.c

WORKDIR /root/AFLplusplus-LEGO
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 make -f GNUmakefile.llvm afl-compiler-rt.o

COPY container_scripts/make_driver_help_object.sh  /root/make_driver_help_object.sh
RUN chmod 777 /root/make_driver_help_object.sh

WORKDIR /root

FROM ubuntu_with_aflpp AS ubuntu_with_afl
COPY --from=afl_src /root/afl /root/afl
WORKDIR /root/afl
RUN make
WORKDIR /root/afl/llvm_mode
RUN LLVM_CONFIG=llvm-config-10 make

FROM ubuntu_with_aflpp AS LEGO_shenzhou
COPY --from=shentong_bin /root/shentong /root/shentong

WORKDIR /root/AFLplusplus
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make clean
RUN sed -i "s/#define MAP_SIZE_POW2 *16/#define MAP_SIZE_POW2 20/g" /root/AFLplusplus/include/config.h
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make

WORKDIR /root/AFLplusplus/qemu_mode
RUN apt install -y ninja-build
RUN apt install -y gcc
RUN apt install -y g++
RUN apt install -y pkg-config
RUN apt install -y libglib2.0-dev
RUN /root/AFLplusplus/qemu_mode/build_qemu_support.sh
RUN apt install -y unixodbc
RUN apt install -y tmux
RUN apt install -y fish
RUN apt install -y psmisc

WORKDIR /root/
RUN echo -e "1\n1\n1\n1\n\nO\nY\n1\nY\n1\n0\n1\n0\n1\n0\n1\nY\nY\nY\n0\n1\n" | /root/shentong/setup
RUN chown root /opt/ShenTong/bin/oscar

COPY container_scripts/make_driver_help_object.sh /root/make_driver_help_object.sh
COPY autodriver.cpp                               /root/autodriver.cpp
COPY client_new.hh                                /root/client_new.hh
COPY libclientnew.a                               /root/libclientnew.a
RUN chmod u+x /root/make_driver_help_object.sh
RUN LEGO_MAP_SIZE_DEFAULT_VALUE=263000 \
    /root/AFLplusplus-LEGO/afl-clang-fast++ \
    $(LEGO_MAP_SIZE_DEFAULT_VALUE=263000 bash ./make_driver_help_object.sh) -g \
    /root/autodriver.cpp -lpthread \
    /root/libclientnew.a \
    -L/opt/ShenTong/odbc/lib/ -loscarodbc \
    -o /root/autodriver

COPY container_scripts/shenzhou/run_fuzz.sh        /root/run_fuzz.sh
COPY container_scripts/shenzhou/reset_lv2.sh       /root/reset_lv2.sh
COPY container_scripts/shenzhou/reset_lv3.sh       /root/reset_lv3.sh
COPY container_scripts/shenzhou/reset_smart.sh     /root/reset_smart.sh
COPY shenzhou                                      /root/input-set
COPY merge.cpp.so                                  /root/merge.so

RUN chmod u+x /root/*.sh

FROM ubuntu_with_aflpp AS LEGO_mongodb

COPY --from=mongodb_src  /root/mongodb  /root/mongodb

WORKDIR /root/mongodb
RUN apt install -y python3
RUN apt install -y pip
RUN pip install requirements_parser
RUN pip install -r etc/pip/compile-requirements.txt
RUN apt install -y libssl-dev
RUN apt install -y liblzma-dev
RUN apt install -y libcurl4-openssl-dev
RUN python3 buildscripts/scons.py \
    CC=/root/AFLplusplus/afl-clang-fast \
    CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-g -fsanitize=address" \
    CXXFLAGS="-g -fsanitize=address" \
    LINKFLAGS="-g -fsanitize=address" \
    --allocator=system \
    install-mongod

RUN python3 buildscripts/scons.py \
    CC=/root/AFLplusplus/afl-clang-fast \
    CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-g -fsanitize=address" \
    CXXFLAGS="-g -fsanitize=address" \
    LINKFLAGS="-g -fsanitize=address" \
    --allocator=system \
    install-mongo

####################################
# LEGO comdb2 version.             #
####################################
FROM ubuntu_with_aflpp AS LEGO_comdb2

COPY --from=comdb2_src /root/comdb2 /root/comdb2

RUN apt  update
RUN apt install -y build-essential bison flex libprotobuf-c-dev
RUN apt install -y libreadline-dev libsqlite3-dev libssl-dev libunwind-dev
RUN apt install -y libz1 libz-dev make gawk protobuf-c-compiler
RUN apt install -y uuid-dev liblz4-tool liblz4-dev libprotobuf-c1 libsqlite3-0
RUN apt install -y libuuid1 libz1 tzdata ncurses-dev tcl
RUN apt install -y libevent-dev gdb

WORKDIR /root/bld_original
RUN CC=clang-12 CXX=clang++-12 \
    CFLAGS="-Wno-error=void-pointer-to-enum-cast" \
    CXXFLAGS="-Wno-error=void-pointer-to-enum-cast" \
    cmake /root/comdb2
RUN make -j20
RUN make install -j20
RUN make install -j20 DESTDIR=/root/bin_original

RUN for x in /root/bin_original/opt/bb/*; do cp $x /usr/local -r; done

ENV LD_LIBRARY_PATH=/usr/local/lib/

WORKDIR /root/bld_fast
RUN CC=/root/AFLplusplus/afl-clang-fast \
    CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-Wno-error=void-pointer-to-enum-cast" \
    CXXFLAGS="-Wno-error=void-pointer-to-enum-cast" \
    LD=/root/AFLplusplus/afl-clang-fast \
    cmake /root/comdb2
RUN AFL_USE_ASAN=1 make install -j20 DESTDIR=/root/bin_fast

RUN cp /root/bin_fast/opt/bb/bin/comdb2 /usr/local/bin/

RUN apt -y install psmisc

WORKDIR /root/
COPY driver/comdb2_client.o.LEGO   /root/comdb2_client.o
COPY driver/comdb2_driver.o.LEGO   /root/comdb2_driver.o
COPY driver/driver_utils.o.LEGO     /root/driver_utils.o
COPY container_scripts/make_driver_help_object2.sh  /root/make_driver_help_object.sh
RUN chmod 777 /root/make_driver_help_object.sh

WORKDIR /root
RUN /root/AFLplusplus-LEGO/afl-clang-fast++ driver_utils.o comdb2_client.o comdb2_driver.o $(/root/make_driver_help_object.sh /usr/local/bin/comdb2) -o COMDB2_driver -lcdb2api

COPY custom_mutator/comdb2_seqfuzz.so.LEGO              /root/seqfuzz.so
COPY input/comdb2                                       /root/input

COPY squirrel_lib/mysql/init_lib/                 /root/fuzzing/fuzz_root/init_lib/
COPY squirrel_lib/mysql/init_lib/                 /root/fuzzing/fuzz_root/mysql_initlib/
COPY squirrel_lib/mysql/global_data_lib_mysql     /root/fuzzing/fuzz_root/
COPY squirrel_lib/mysql/safe_generate_type_mysql  /root/fuzzing/fuzz_root/
COPY squirrel_lib/mysql/skip_keyword              /root/fuzzing/fuzz_root/
COPY squirrel_lib/mysql/skip_keyword              /root/
COPY squirrel_lib/comdb2/init_lib                 /root/init_lib
COPY squirrel_lib/comdb2/pragma                   /root/pragma                        

WORKDIR /root/

# AFL_DEBUG=1 AFL_SHUFFLE_QUEUE=1 AFL_FAST_CAL=1 AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/seqfuzz.so AFL_FORKSRV_INIT_TMOUT=100000 /root/AFLplusplus/afl-fuzz -p exploit -i /root/input/ -o out -t 100000 -- /root/COMDB2_driver

####################################
# LEGO mysql version.              #
####################################
FROM ubuntu_with_aflpp AS LEGO_mysql

COPY --from=mysql_src /root/mysql-server /root/mysql-server

RUN apt update
RUN apt install -y wget libssl-dev
RUN apt install -y pkg-config
RUN apt install -y bison
RUN apt install -y libudev-dev
RUN apt install -y net-tools

WORKDIR /root/
RUN mkdir boost
RUN wget https://liquidtelecom.dl.sourceforge.net/project/boost/boost/1.73.0/boost_1_73_0.tar.gz -O boost/boost_1_73_0.tar.gz
RUN tar -xzvf boost/boost_1_73_0.tar.gz -C boost/

WORKDIR /root/mysql-server
RUN git checkout tags/mysql-8.0.28

WORKDIR /root/bld_original
RUN CC=clang-12 \
    CXX=clang++-12 \
    cmake ../mysql-server -DWITH_BOOST=../boost
RUN make install DESTDIR=/root/bin_original -j20
RUN make install

WORKDIR /root/AFLplusplus
# RUN git checkout origin/release
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 make

WORKDIR /root/bld_fast
RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
    cmake ../mysql-server -DWITH_BOOST=../boost -DWITH_ASAN=1
RUN make libprotobuf -j20
RUN make gen_lex_token -j20
RUN make mysqld -j20
RUN make mysqld install DESTDIR=/root/bin_fast -j20
RUN cp /root/bin_fast/usr/local/mysql/bin/mysqld /usr/local/mysql/bin/mysqld

RUN apt update
RUN apt -y install psmisc fish
RUN apt -y install tmux
RUN apt -y install emacs

WORKDIR /root/
# COPY driver/mariadb_client.o.LEGO   /root/mariadb_client.o
# COPY driver/mariadb_driver.o.LEGO   /root/mariadb_driver.o
# COPY driver/driver_utils.o.LEGO     /root/driver_utils.o
# COPY container_scripts/make_driver_help_object2.sh  /root/make_driver_help_object.sh
RUN chmod 777 /root/make_driver_help_object.sh

COPY libclientnew.a                /root/libclientnew.a
COPY autodriver.cpp                /root/autodriver.cpp
COPY client_new.hh                 /root/client_new.hh

WORKDIR /root
RUN /root/AFLplusplus-LEGO/afl-clang-fast++ -I/usr/local/mysql/include/ /root/autodriver.cpp $(/root/make_driver_help_object.sh /usr/local/mysql/bin/mysqld) -o autodriver      -L/usr/local/mysql/lib/ -lmysqlclient libclientnew.a -lpthread

# COPY container_scripts/mysql/run_fuzz_new.sh            /root/run_fuzz.sh
# COPY container_scripts/mysql/run_mysqld__mysql_new.sh   /root/run_mysqld.sh
# COPY container_scripts/mysql/run_instance_new.sh        /root/run_instance.sh
# COPY container_scripts/mysql/mysqld_init__mysql_new.sh  /root/mysqld_init.sh
# COPY container_scripts/mysql/command_when_crash.sh      /root/command_when_crash.sh
# COPY container_scripts/mysql/command_when_new_round.sh  /root/command_when_new_round.sh
# COPY custom_mutator/mysql_seqfuzz.so.LEGO               /root/seqfuzz.so
# COPY input/mysql                                        /root/input

# COPY squirrel_lib/mysql/init_lib/                 /root/fuzzing/fuzz_root/init_lib/
# COPY squirrel_lib/mysql/init_lib/                 /root/fuzzing/fuzz_root/mysql_initlib/
# COPY squirrel_lib/mysql/global_data_lib_mysql     /root/fuzzing/fuzz_root/
# COPY squirrel_lib/mysql/safe_generate_type_mysql  /root/fuzzing/fuzz_root/
# COPY squirrel_lib/mysql/skip_keyword              /root/fuzzing/fuzz_root/
# COPY squirrel_lib/mysql/skip_keyword              /root/

COPY container_scripts/mysql/sqlsim_client_init_mysql.sh   /root/sqlsim_client_init_mysql.sh
COPY container_scripts/mysql/sqlsim_client_kill_mysql.sh   /root/sqlsim_client_kill_mysql.sh
COPY container_scripts/mysql/build_fast_dir.sh             /root/build_fast_dir.sh
COPY container_scripts/mysql/fuzz_command.sh               /root/fuzz_command.sh
COPY container_scripts/mysql/fuzz_config_example.sh        /root/fuzz_config_example.sh
COPY container_scripts/mysql/run_fuzz.sh                   /root/run_fuzz.sh
COPY container_scripts/run_fuzz_reorder_only.sh             /root/run_fuzz_reorder_only.sh
COPY mysql                                                 /root/input-set
COPY merge.cpp.so                                          /root/merge.so


RUN chmod 777 /root/*.sh

COPY split_testcase_file.cpp.extension                  /root/split_testcase_file
COPY split_testcase_by_0.cpp.extension                  /root/split_testcase_by_0
COPY custom_mutator_tester.cpp.extension                /root/custom_mutator_tester
COPY show_case_db_status_metadata_version.cpp.extension /root/show_case_db_status_metadata_version
COPY custom_mutator_tester_double_file.cpp.extension    /root/custom_mutator_tester_double_file
# COPY show_case_db_status.cpp.extension                  /root/show_case_db_status
COPY analysis_testcase_metadata_version.cpp.extension   /root/analysis_testcase_metadata_version

RUN git clone https://github.com/Lego2021/LEGO.git /root/LEGO
RUN cp -r /root/LEGO/squirrel_lib/mysql/* /root/
RUN cp /root/LEGO/custom_mutator/mysql_seqfuzz.so.LEGO /root/seqfuzz.so
RUN mkdir -p /root/fuzzing/fuzz_root
RUN cp -r /root/LEGO/squirrel_lib/mysql/* /root/fuzzing/fuzz_root
RUN cp -r /root/fuzzing/fuzz_root/init_lib /root/fuzzing/fuzz_root/mysql_initlib
RUN cp -r /root/init_lib /root/mysql_initlib

COPY container_scripts/run_fuzz_reorder_only.sh                /root/run_fuzz_reorder_only.sh
COPY container_scripts/run_fuzz_reorder_only_with_log.sh       /root/run_fuzz_reorder_only_with_log.sh
COPY container_scripts/run_fuzz_with_log.sh                    /root/run_fuzz_with_log.sh

# AFL_PRELOAD=/usr/local/mysql/lib/libmysqlclient.so AFL_DEBUG=1 AFL_SHUFFLE_QUEUE=1 AFL_FAST_CAL=1 AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1 AFL_FORKSRV_INIT_TMOUT=100000 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/seqfuzz.so /root/AFLplusplus/afl-fuzz -p exploit -i /root/input/ -o out -t 100000 -- /root/mysql_driver -uroot --datadir=/usr/local/mysql/data

# sqlmix version:

# common options:
#       export AFL_PRELOAD=/root/bin_original/usr/local/mysql/lib/libmysqlclient.so LD_PRELOAD=/root/bin_original/usr/local/mysql/lib/libmysqlclient.so AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1
#       export SQLSIM_DISABLE_STARTUP_RESTART=1 SQLSIM_CONN_PORT=1000 SQLSIM_CONN_IP=127.0.0.1 SQLSIM_USERNAME=root SQLSIM_KILL_SERVER="/root/sqlsim_client_kill_mysql.sh 1000" SQLSIM_RESTART_SERVER="/root/sqlsim_client_init_mysql.sh 1000"
#       export SQLSIM_TARGET_ENV="SQLSIM_DISABLE_STARTUP_RESTART='' SQLSIM_CONN_PORT='2000' SQLSIM_CONN_IP='127.0.0.1' SQLSIM_USERNAME='root' SQLSIM_KILL_SERVER='/root/sqlsim_client_kill_mysql.sh 2000' SQLSIM_RESTART_SERVER='/root/sqlsim_client_init_mysql.sh 2000 /usr/local/mysql/bin/mysqld'"
#       export SQLSIM_TIMEOUT_MS=50
#       export SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so SQLSIM_WHOLE_TESTCASE=1
# fuzz command: /root/AFLplusplus/afl-fuzz -i /root/input-set/ -o out/ttt -t 100000 -- /root/autodriver

####################################
# LEGO mariadb version.            #
####################################
FROM ubuntu_with_aflpp AS LEGO_mariadb

COPY --from=mariadb_src /root/mariadb /root/mariadb
RUN apt -y install gnutls-dev
RUN apt -y install bison
RUN apt -y install flex
RUN apt -y install psmisc
RUN apt install -y net-tools

WORKDIR /root/mariadb
RUN git checkout tags/mariadb-10.7.1

WORKDIR /root/bld_original
RUN CC=clang-12 \
    CXX=clang++-12 \
    cmake ../mariadb
RUN make install DESTDIR=/root/bin_original -j20
RUN make install -j20

WORKDIR /root/bld_fast
RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    cmake ../mariadb
RUN make -j20
RUN make install DESTDIR=/root/bin_fast -j20

RUN cp /root/bin_fast/usr/local/mysql/bin/mysqld /usr/local/mysql/bin/mysqld

WORKDIR /root/bld_coverage
RUN CC=clang-12 CXX=clang++-12 \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    cmake ../mariadb
RUN make install DESTDIR=/root/bin_coverage -j20

RUN apt -y install tmux
RUN apt -y install emacs
RUN apt -y install fish
RUN apt -y install libmysqlclient-dev

WORKDIR /root/
# COPY driver/mariadb_client.o.LEGO  /root/mariadb_client.o
# COPY driver/mariadb_driver.o.LEGO  /root/mariadb_driver.o
# COPY driver/driver_utils.o.LEGO    /root/driver_utils.o
# COPY container_scripts/make_driver_help_object2.sh  /root/make_driver_help_object.sh
RUN chmod 777 /root/make_driver_help_object.sh

COPY libclientnew.a             /root/libclientnew.a
COPY autodriver.cpp             /root/autodriver.cpp
COPY client_new.hh              /root/client_new.hh

WORKDIR /root
RUN /root/AFLplusplus-LEGO/afl-clang-fast++ -I/usr/local/mysql/include/ /root/autodriver.cpp $(/root/make_driver_help_object.sh /usr/local/mysql/bin/mysqld) -o autodriver      -L/usr/local/mysql/lib/ -lmysqlclient libclientnew.a -lpthread

COPY container_scripts/mariadb/sqlsim_client_init_mariadb.sh   /root/sqlsim_client_init_mysql.sh
COPY container_scripts/mariadb/sqlsim_client_kill_mariadb.sh   /root/sqlsim_client_kill_mysql.sh
COPY container_scripts/mariadb/fuzz_command.sh                 /root/fuzz_command.sh
COPY container_scripts/mariadb/fuzz_config_example.sh          /root/fuzz_config_example.sh
COPY container_scripts/mariadb/build_fast_dir.sh               /root/build_fast_dir.sh
COPY container_scripts/mariadb/run_fuzz.sh                     /root/run_fuzz.sh
COPY container_scripts/run_fuzz_reorder_only.sh             /root/run_fuzz_reorder_only.sh
COPY mariadb                                                   /root/input-set
COPY merge.cpp.so                                              /root/merge.so

RUN chmod 777 /root/*.sh

COPY split_testcase_file.cpp.extension                  /root/split_testcase_file
COPY split_testcase_by_0.cpp.extension                  /root/split_testcase_by_0
COPY custom_mutator_tester.cpp.extension                /root/custom_mutator_tester
COPY show_case_db_status_metadata_version.cpp.extension /root/show_case_db_status_metadata_version
COPY custom_mutator_tester_double_file.cpp.extension    /root/custom_mutator_tester_double_file
# COPY show_case_db_status.cpp.extension                  /root/show_case_db_status
COPY analysis_testcase_metadata_version.cpp.extension   /root/analysis_testcase_metadata_version

RUN git clone https://github.com/Lego2021/LEGO.git /root/LEGO
RUN cp -r /root/LEGO/squirrel_lib/mysql/* /root/
RUN cp /root/LEGO/custom_mutator/mysql_seqfuzz.so.LEGO /root/seqfuzz.so
RUN mkdir -p /root/fuzzing/fuzz_root
RUN cp -r /root/LEGO/squirrel_lib/mysql/* /root/fuzzing/fuzz_root
RUN cp -r /root/fuzzing/fuzz_root/init_lib /root/fuzzing/fuzz_root/mysql_initlib
RUN cp -r /root/init_lib /root/mysql_initlib

COPY container_scripts/run_fuzz_reorder_only.sh                /root/run_fuzz_reorder_only.sh
COPY container_scripts/run_fuzz_reorder_only_with_log.sh       /root/run_fuzz_reorder_only_with_log.sh
COPY container_scripts/run_fuzz_with_log.sh                    /root/run_fuzz_with_log.sh
COPY clean_timeout.cpp.so                               /root/clean_timeout.so

# AFL_PRELOAD=/usr/local/mysql/lib/libmariadb.so AFL_DEBUG=1 AFL_SHUFFLE_QUEUE=1 AFL_FAST_CAL=1 AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1 AFL_FORKSRV_INIT_TMOUT=20000 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/seqfuzz.so /root/AFLplusplus/afl-fuzz -p exploit -i /root/input/ -o out -t 20000 -- /root/mysql_driver -uroot --datadir=/usr/local/mysql/data

####################################
# LEGO postgresql version.         #
####################################
FROM ubuntu_with_aflpp AS lego_postgres_baby

COPY --from=postgres_src /root/postgres /root/postgres

RUN apt update
RUN apt -y install locales
RUN apt -y install libz-dev
RUN apt -y install bison
RUN apt -y install flex
RUN apt -y install tmux gdb fish emacs
RUN apt -y install psmisc
RUN apt -y install libmysqlclient-dev
RUN apt -y install libpq-dev

WORKDIR /root/postgres
RUN git checkout tags/REL_14_1

FROM lego_postgres_baby AS lego_postgres_cov
WORKDIR /root/bld_cov
RUN CC=clang-12 CXX=clang++-12 \
                         CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
                         CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
                         LDFLAGS="-fprofile-instr-generate -fcoverage-mapping -lpthread -pthread -lrt -Wl,--no-as-needed -ldl" \
                         /root/postgres/configure --without-readline

FROM lego_postgres_baby AS LEGO_postgres

WORKDIR /root/bld_original
RUN sed "s/! nm -A -u \$< 2>\/dev\/null | grep -v __cxa_atexit | grep exit//g" -i /root/postgres/src/interfaces/libpq/Makefile
RUN sed "s/nm -A -u \$< 2>\/dev\/null | grep -v __cxa_atexit | grep exit/(( 0 != 0 ))/g" -i /root/postgres/src/interfaces/libpq/Makefile
RUN CC=clang-12 \
    CXX=clang++-12 \
    /root/postgres/configure --without-readline
RUN make -j20
RUN make install DESTDIR=/root/bin_original -j20
RUN make install -j20

WORKDIR /root/bld_fast
RUN AFL_LLVM_DICT2FILE=/root/llvm.dict \
    CC=/root/AFLplusplus/afl-clang-fast \
    CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping -lpthread -pthread -lrt -Wl,--no-as-needed -ldl" \
    /root/postgres/configure --without-readline
RUN AFL_LLVM_DICT2FILE=/root/llvm.dict make -j20
RUN make install DESTDIR=/root/bin_fast -j20
RUN cp /root/bin_fast/usr/local/pgsql/bin/postgres /usr/local/pgsql/bin/postgres

WORKDIR /root/bld_coverage
RUN CC=clang-12 \
    CXX=clang++-12 \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    /root/postgres/configure --without-readline
RUN make install DESTDIR=/root/bin_coverage -j20
# RUN make install -j20

# COPY driver.cpp                    /root/target.cc
COPY autodriver.cpp                /root/autodriver.cpp
COPY client_new.hh                 /root/client_new.hh
COPY libclientnew.a                /root/libclientnew.a

WORKDIR /root
# RUN /root/AFLplusplus-LEGO/afl-clang-fast++ -I/usr/local/pgsql/include/ /root/target.cc      $(/root/make_driver_help_object.sh /usr/local/pgsql/bin/postgres) -o postgres_driver -L/usr/local/pgsql/lib/ -lpq
RUN /root/AFLplusplus-LEGO/afl-clang-fast++ -I/usr/local/pgsql/include/ /root/autodriver.cpp $(/root/make_driver_help_object.sh /usr/local/pgsql/bin/postgres) -o autodriver      -L/usr/local/pgsql/lib/ -lpq libclientnew.a -lpthread
RUN ln -s /usr/local/pgsql/lib/libpq.so /usr/local/lib/libpq.so
RUN apt -y install sudo
RUN useradd postgres
RUN chmod 777 /root
RUN mkdir /usr/local/pgsql/data
RUN chown postgres /usr/local/pgsql/data

RUN chmod a+r /root
RUN chmod a+x /root
RUN chmod a+x /tmp
RUN mkdir /root/out
RUN chmod 777 /root/out
RUN mkdir /home/postgres
RUN chown postgres /home/postgres

RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales

# COPY fuzz_root/input                            /root/input
# COPY fuzz_root/init_lib/                        /root/fuzzing/fuzz_root/postgres_initlib/
# COPY fuzz_root/safe_generate_type               /root/fuzzing/fuzz_root/
# COPY fuzz_root/global_data_lib                  /root/fuzzing/fuzz_root/

COPY container_scripts/postgres/sqlsim_restart_pg.sh        /root/sqlsim_restart_pg.sh
COPY container_scripts/postgres/sqlsim_client_init_pg.sh    /root/sqlsim_client_init_pg.sh
COPY container_scripts/postgres/sqlsim_kill_pg.sh           /root/sqlsim_kill_pg.sh
COPY container_scripts/postgres/sqlsim_client_kill_pg.sh    /root/sqlsim_client_kill_pg.sh
COPY container_scripts/postgres/run_fuzz.sh                 /root/run_fuzz.sh
COPY container_scripts/run_fuzz_reorder_only.sh             /root/run_fuzz_reorder_only.sh
COPY postgres                                               /root/input-set

RUN chmod 777 /root/*.sh

# COPY squirrel.cpp.so                                    /root/squirrel.so
# COPY trimmer.cpp.so                                     /root/trimmer.so
COPY merge.cpp.so                                       /root/merge.so
COPY clean_timeout.cpp.so                               /root/clean_timeout.so
# COPY sqlsmith.cpp.so                                    /root/sqlsmith.so
# COPY prestmt.cpp.so                                     /root/prestmt.so

COPY split_testcase_file.cpp.extension                  /root/split_testcase_file
COPY split_testcase_by_0.cpp.extension                  /root/split_testcase_by_0
COPY custom_mutator_tester.cpp.extension                /root/custom_mutator_tester
COPY show_case_db_status_metadata_version.cpp.extension /root/show_case_db_status_metadata_version
COPY custom_mutator_tester_double_file.cpp.extension    /root/custom_mutator_tester_double_file
# COPY show_case_db_status.cpp.extension                  /root/show_case_db_status
COPY analysis_testcase_metadata_version.cpp.extension   /root/analysis_testcase_metadata_version
COPY merge_testcase_to_one.cpp.extension                /root/merge_testcase_to_one
COPY container_scripts/run_fuzz_reorder_only.sh                /root/run_fuzz_reorder_only.sh
COPY container_scripts/run_fuzz_reorder_only_with_log.sh       /root/run_fuzz_reorder_only_with_log.sh
COPY container_scripts/run_fuzz_with_log.sh                    /root/run_fuzz_with_log.sh
COPY analysis_semantic_error_in_log.cpp.extension       /root/analysis_semantic_error_in_log.cpp

RUN chmod 777 /root/*.sh 
RUN usermod -g root postgres

# RUN chown postgres /root/input
# RUN chown -R postgres /root/fuzzing

# gdb --args /usr/local/pgsql/lib/libpq.so ./split_testcase_file /root/postgres/src/test/regress/sql/create_table.sql /root/out/tmpx

# AFL_PRELOAD=/usr/local/pgsql/lib/libpq.so AFL_SHUFFLE_QUEUE=1 AFL_FAST_CAL=1 AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/seqfuzz.so AFL_FORKSRV_INIT_TMOUT=20000 sudo -E -u postgres /root/AFLplusplus/afl-fuzz -p exploit -i /root/input/ -o out -t 100 -- /root/postgres_driver -D /usr/local/pgsql/data

# SQLSIM_RESTART_PG_ASYNC="LSAN_OPTIONS=detect_leaks=0 /root/sqlsim_restart_pg.sh &" SQLSIM_DRIVER_CONN_CMD="hostaddr=127.0.0.1 port=5432 dbname=x user=postgres" LD_PRELOAD=/usr/local/lib/libpq.so AFL_PRELOAD=/usr/local/lib/libpq.so /root/AFLplusplus/afl-fuzz -i /root/postgres/src/test/regress/sql/ -o out/out -t 10000 -- /root/postgres_driver

# mkdir /root/input-set
# cp --backup=numbered /root/postgres/*/*/*.sql /root/postgres/*/*/*/*.sql /root/postgres/*/*/*/*/*.sql /root/postgres/*/*/*/*/*/*.sql /root/input-set/

#######################
# for postgres_driver #
#######################

# optional options: export AFL_PERSISTENT_RECORD=10 SQLSIM_LIMIT_MERGE=1
# merge: PORT_FOR_FUZZ=5432 PORT_FOR_CLIENT=6432 AFL_PERSISTENT_RECORD=10 SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 SQLSIM_ASYNC_KILL_PG="/root/sqlsim_kill_pg.sh $PORT_FOR_FUZZ &" SQLSIM_CLIENT_KILL_SERVER_CMD="/root/sqlsim_client_kill_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CLIENT_INIT_SHELL_CMD="/root/sqlsim_client_init_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CLIENT_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_CLIENT dbname=x user=postgres connect_timeout=4" AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 SQLSIM_RESTART_PG_ASYNC="LSAN_OPTIONS=detect_leaks=0 /root/sqlsim_restart_pg.sh $PORT_FOR_FUZZ &" SQLSIM_DRIVER_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_FUZZ dbname=x user=postgres connect_timeout=4" LD_PRELOAD=/usr/local/lib/libpq.so AFL_PRELOAD=/usr/local/lib/libpq.so /root/AFLplusplus/afl-fuzz -i /root/input-set/ -o out/merge4 -t 50 -- /root/postgres_driver
# master: PORT_FOR_FUZZ=5432 PORT_FOR_CLIENT=6432 AFL_PERSISTENT_RECORD=10 SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 SQLSIM_ASYNC_KILL_PG="/root/sqlsim_kill_pg.sh $PORT_FOR_FUZZ &" SQLSIM_CLIENT_KILL_SERVER_CMD="/root/sqlsim_client_kill_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CLIENT_INIT_SHELL_CMD="/root/sqlsim_client_init_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CLIENT_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_CLIENT dbname=x user=postgres connect_timeout=4" SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 SQLSIM_RESTART_PG_ASYNC="LSAN_OPTIONS=detect_leaks=0 /root/sqlsim_restart_pg.sh $PORT_FOR_FUZZ &" SQLSIM_DRIVER_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_FUZZ dbname=x user=postgres connect_timeout=4" LD_PRELOAD=/usr/local/lib/libpq.so AFL_PRELOAD=/usr/local/lib/libpq.so /root/AFLplusplus/afl-fuzz -i /root/input-set/ -o out -M master1 -t 100 -- /root/postgres_driver

# ENV for test:
# export PORT_FOR_FUZZ=5432 PORT_FOR_CLIENT=6432
# export SQLSIM_DISABLE_SELF_MUTATE=1  AFL_DISABLE_TRIM=1 SQLSIM_ASYNC_KILL_PG="/root/sqlsim_kill_pg.sh $PORT_FOR_FUZZ &" SQLSIM_CLIENT_KILL_SERVER_CMD="/root/sqlsim_client_kill_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CLIENT_INIT_SHELL_CMD="/root/sqlsim_client_init_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CLIENT_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_CLIENT dbname=x user=postgres connect_timeout=4" AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 SQLSIM_RESTART_PG_ASYNC="LSAN_OPTIONS=detect_leaks=0 /root/sqlsim_restart_pg.sh $PORT_FOR_FUZZ &" SQLSIM_DRIVER_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_FUZZ dbname=x user=postgres connect_timeout=4" LD_PRELOAD=/usr/local/lib/libpq.so AFL_PRELOAD=/usr/local/lib/libpq.so

##################
# for autodriver #
##################

# options for debug: export AFL_NO_UI=1 AFL_DEBUG=1 SQLSIM_DEBUG=1 AFL_BENCH_UNTIL_CRASH=1

# optional options: export AFL_PERSISTENT_RECORD=100 SQLSIM_LIMIT_MERGE=1

# common options: 
#     export LD_PRELOAD=/usr/local/lib/libpq.so AFL_PRELOAD=/usr/local/lib/libpq.so
#     export SQLSIM_TIMEOUT_MS=50 PORT_FOR_FUZZ=9999 PORT_FOR_CLIENT=8888 AFL_FAST_CAL=1 SQLSIM_DISABLE_STARTUP_RESTART=1
#     export SQLSIM_SERVER_PORT=$PORT_FOR_CLIENT AFL_PERSISTENT_RECORD=10 SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 SQLSIM_CLIENT_KILL_SERVER_CMD="/root/sqlsim_client_kill_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CLIENT_INIT_SHELL_CMD="/root/sqlsim_client_init_pg.sh $PORT_FOR_CLIENT > /dev/null 2> /dev/null" SQLSIM_CUSTOM_DBNAME_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_CLIENT dbname=%s user=postgres connect_timeout=4" SQLSIM_CLIENT_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_CLIENT dbname=x user=postgres connect_timeout=4" AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 SQLSIM_DRIVER_CONN_CMD="hostaddr=127.0.0.1 port=$PORT_FOR_FUZZ dbname=x user=postgres connect_timeout=4" LD_PRELOAD=/usr/local/lib/libpq.so AFL_PRELOAD=/usr/local/lib/libpq.so SQLSIM_TARGET_ENV="SQLSIM_DISABLE_STARTUP_RESTART='' SQLSIM_CLIENT_INIT_SHELL_CMD='LSAN_OPTIONS=detect_leaks=0 /root/sqlsim_client_init_pg.sh $PORT_FOR_FUZZ /usr/local/pgsql/bin/postgres' SQLSIM_CLIENT_KILL_SERVER_CMD='/root/sqlsim_client_kill_pg.sh $PORT_FOR_FUZZ' SQLSIM_CUSTOM_DBNAME_CONN_CMD='hostaddr=127.0.0.1 port=$PORT_FOR_FUZZ dbname=%s user=postgres connect_timeout=4' SQLSIM_CLIENT_CONN_CMD='hostaddr=127.0.0.1 port=$PORT_FOR_FUZZ user=postgres connect_timeout=4 dbname=x' SQLSIM_SERVER_PORT='$PORT_FOR_FUZZ'"
# fuzz command: /root/AFLplusplus/afl-fuzz -i /root/input-set/ -o out/ttt -t 100000 -- /root/autodriver

####################################
# LEGO duckdb version.             #
####################################
FROM ubuntu_with_aflpp AS lego_duckdb_baby

COPY --from=duckdb_src /root/duckdb /root/duckdb
RUN apt update
RUN apt -y install tmux
RUN apt -y install gdb
RUN apt -y install fish 
RUN apt -y install emacs
RUN apt -y install libpqxx-dev
RUN apt -y install libboost-regex-dev
RUN apt -y install libsqlite3-dev
RUN apt -y install cmake
RUN apt -y install maven
RUN apt -y install openjdk-8-jdk
RUN apt -y install openjdk-8-jre

# Normal version.
FROM lego_duckdb_baby AS lego_duckdb_v0_3_2_original
WORKDIR /root/duckdb/
RUN git checkout tags/v0.3.2
WORKDIR /root/bld_original
RUN CC=clang-12 CXX=clang++-12 cmake /root/duckdb/
RUN make install DESTDIR=/root/bin_original -j20

# Coverage version. For running SQLsmith.
FROM lego_duckdb_baby AS lego_duckdb_v0_3_2_cov
WORKDIR /root/duckdb
RUN git checkout tags/v0.3.2
WORKDIR /root/bld_coverage
RUN CC=clang-12 CXX=clang++-12 \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    cmake /root/duckdb/ -DBUILD_SQLSMITH=1 -DJDBC_DRIVER=1 -DCMAKE_BUILD_TYPE=Release
RUN make install DESTDIR=/root/bin_coverage -j20

# Coverage version. For running SQLsmith.
FROM lego_duckdb_baby AS lego_duckdb_v0_2_5_cov
WORKDIR /root/duckdb
RUN git checkout tags/v0.2.5
WORKDIR /root/bld_coverage_old
RUN CC=clang-12 CXX=clang++-12 \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    cmake /root/duckdb/ -DBUILD_SQLSMITH=1 -DJDBC_DRIVER=1 -DCMAKE_BUILD_TYPE=Release
RUN make install DESTDIR=/root/bin_coverage_old -j20

# AFL inst no-ASAN, release.
FROM lego_duckdb_baby AS lego_duckdb_v_0_3_2_afl
WORKDIR /root/duckdb
RUN git checkout tags/v0.3.2
WORKDIR /root/bld_afl_perf
RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    cmake /root/duckdb/ -DCMAKE_BUILD_TYPE=Release
RUN make install DESTDIR=/root/bin_afl_perf -j20

FROM lego_duckdb_baby AS lego_duckdb_v_0_3_2_afl__
COPY --from=ubuntu_with_afl /root/afl /root/afl
WORKDIR /root/duckdb
RUN git checkout tags/v0.3.2
WORKDIR /root/bld_afl_perf__
RUN CC=/root/afl/afl-clang-fast CXX=/root/afl/afl-clang-fast++ \
    cmake /root/duckdb/ -DCMAKE_BUILD_TYPE=Release
RUN make install DESTDIR=/root/bin_afl_perf__ -j20

# AFL inst, ASAN, debug.
FROM lego_duckdb_baby AS lego_duckdb_v_0_3_2_afl_debug_asan
WORKDIR /root/duckdb
RUN git checkout tags/v0.3.2
WORKDIR /root/bld_afl_asan_debug
RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-fsanitize=address" CXXFLAGS="-fsanitize=address" \
    LDFLAGS="-fsanitize=address" \
    cmake /root/duckdb/ -DCMAKE_BUILD_TYPE=Release
RUN AFL_USE_ASAN=1 make install DESTDIR=/root/bin_afl_asan_debug -j20

# config sqlancer
FROM lego_duckdb_baby AS lego_duckdb_sqlancer
COPY --from=sqlancer_src /root/sqlancer /root/sqlancer
WORKDIR /root/sqlancer
RUN mvn package -DskipTests

# config squirrel
FROM lego_duckdb_baby AS lego_duckdb_squirrel
COPY --from=squirrel_src /root/squirrel /root/squirrel
WORKDIR /root/squirrel/SQLite/AFL
RUN make afl-fuzz

FROM lego_duckdb_baby AS LEGO_duckdb
COPY --from=lego_duckdb_v0_3_2_original /root/bld_original /root/bld_original
COPY --from=lego_duckdb_v0_3_2_original /root/bin_original /root/bin_original
COPY --from=lego_duckdb_v0_3_2_cov      /root/bld_coverage /root/bld_coverage
COPY --from=lego_duckdb_v0_3_2_cov      /root/bin_coverage /root/bin_coverage
COPY --from=lego_duckdb_v0_2_5_cov      /root/bld_coverage_old /root/bld_coverage_old
COPY --from=lego_duckdb_v0_2_5_cov      /root/bin_coverage_old /root/bin_coverage_old
COPY --from=lego_duckdb_v_0_3_2_afl     /root/bld_afl_perf /root/bld_afl_perf
COPY --from=lego_duckdb_v_0_3_2_afl     /root/bin_afl_perf /root/bin_afl_perf
COPY --from=lego_duckdb_v_0_3_2_afl_debug_asan     /root/bld_afl_asan_debug /root/bld_afl_asan_debug
COPY --from=lego_duckdb_v_0_3_2_afl_debug_asan     /root/bin_afl_asan_debug /root/bin_afl_asan_debug
COPY --from=lego_duckdb_sqlancer        /root/sqlancer     /root/sqlancer
COPY --from=lego_duckdb_v_0_3_2_afl__   /root/bld_afl_perf__ /root/bld_afl_perf__
COPY --from=lego_duckdb_v_0_3_2_afl__   /root/bin_afl_perf__ /root/bin_afl_perf__
COPY --from=lego_duckdb_squirrel       /root/squirrel/     /root/squirrel

COPY libclientnew.a                /root/libclientnew.a
COPY autodriver.cpp                /root/autodriver.cpp
COPY client_new.hh                 /root/client_new.hh

WORKDIR /root
# With ASAN and DEBUG
RUN AFL_USE_ASAN=1 /root/AFLplusplus/afl-clang-fast++ -fprofile-instr-generate -fcoverage-mapping \
    /root/autodriver.cpp \
    libclientnew.a -lpthread -ldl -L/root/bin_afl_asan_debug/usr/local/lib/ \
    -lduckdb_static -lduckdb_utf8proc -lduckdb_re2 -lduckdb_fmt -lduckdb_fastpforlib \
    -lduckdb_miniz -lduckdb_pg_query -lduckdb_hyperloglog \
    -g -o /root/autodriver_afl_asan_debug
# release and no ASAN
RUN /root/AFLplusplus/afl-clang-fast++ -fprofile-instr-generate -fcoverage-mapping \
    /root/autodriver.cpp \
    libclientnew.a -lpthread -ldl -L/root/bin_afl_perf/usr/local/lib/ \
    -lduckdb_static -lduckdb_utf8proc -lduckdb_re2 -lduckdb_fmt -lduckdb_fastpforlib \
    -lduckdb_miniz -lduckdb_pg_query -lduckdb_hyperloglog \
    -g -o /root/autodriver_afl_perf

RUN cp /root/bld_coverage_old/tools/jdbc/duckdb_jdbc.jar /root/sqlancer/target/lib/duckdb_jdbc-0.2.5.jar

COPY --from=ubuntu_with_afl       /root/afl/     /root/afl

# google/AFL version
RUN /root/afl/afl-clang-fast++ \
    /root/autodriver.cpp \
    libclientnew.a -lpthread -ldl -L/root/bin_afl_perf__/usr/local/lib/ \
    -lduckdb_static -lduckdb_utf8proc -lduckdb_re2 -lduckdb_fmt -lduckdb_fastpforlib \
    -lduckdb_miniz -lduckdb_pg_query -lduckdb_hyperloglog \
    -g -o /root/autodriver_afl_perf__ -ldl

RUN clang++-12 -g -fprofile-instr-generate -fcoverage-mapping \
    /root/autodriver.cpp \
    libclientnew.a -lpthread -ldl -L/root/bin_coverage/usr/local/lib/ -lduckdb \
    -g -o /root/autodriver_coverage

COPY merge.cpp.so                                       /root/merge.so
COPY split_testcase_file.cpp.extension                  /root/split_testcase_file
COPY custom_mutator_tester.cpp.extension                /root/custom_mutator_tester
COPY split_testcase_file.cpp.extension                  /root/split_testcase_file
COPY split_testcase_by_0.cpp.extension                  /root/split_testcase_by_0
COPY custom_mutator_tester.cpp.extension                /root/custom_mutator_tester
COPY show_case_db_status_metadata_version.cpp.extension /root/show_case_db_status_metadata_version
COPY custom_mutator_tester_double_file.cpp.extension    /root/custom_mutator_tester_double_file
# COPY show_case_db_status.cpp.extension                  /root/show_case_db_status
COPY analysis_testcase_metadata_version.cpp.extension   /root/analysis_testcase_metadata_version
COPY duckdb                                             /root/input-set

COPY container_scripts/duckdb/run_sqlsmith.sh                  /root/run_sqlsmith.sh
COPY container_scripts/duckdb/run_sqlancer.sh                  /root/run_sqlancer.sh
COPY container_scripts/duckdb/run_squirrel.sh                  /root/run_squirrel.sh
COPY container_scripts/duckdb/run_sqlmix.sh                    /root/run_sqlmix.sh
COPY container_scripts/duckdb/run_fuzz.sh                      /root/run_fuzz.sh
COPY container_scripts/run_fuzz_reorder_only.sh                /root/run_fuzz_reorder_only.sh
COPY container_scripts/run_fuzz_reorder_only_with_log.sh       /root/run_fuzz_reorder_only_with_log.sh
COPY container_scripts/run_fuzz_with_log.sh                    /root/run_fuzz_with_log.sh
RUN chmod 777 /root/*.sh

COPY fuzz_root/input                                    /root/input
COPY fuzz_root/init_lib                                 /root/init_lib
COPY fuzz_root/pragma                                   /root/pragma                        
COPY squirrel.cpp.so                                    /root/squirrel.so
COPY clean_timeout.cpp.so                               /root/clean_timeout.so

# SQLSIM_DISABLE_TIMEOUT=1 SQLSIM_TIMEOUT_MS=100 LD_PRELOAD=/root/bin_original/usr/local/lib/libduckdb.so SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so /root/AFLplusplus/afl-fuzz -i /root/input-set/ -o /root/out/official_input -S official_input_merge -t 1000 -- /root/autodriver
####################################
# LEGO sqlite version.             #
####################################
FROM ubuntu_with_aflpp AS lego_sqlite_baby

COPY --from=sqlite_src /root/sqlite /root/sqlite

RUN apt update
RUN apt -y install tclsh
RUN apt -y install tmux gdb fish emacs
RUN apt -y install build-essential autoconf autoconf-archive
RUN apt -y install libpqxx-dev libboost-regex-dev libsqlite3-dev
RUN apt -y install cmake
RUN apt -y install maven
RUN apt -y install openjdk-8-jdk
RUN apt -y install openjdk-8-jre

WORKDIR /root/sqlite
RUN git checkout tags/version-3.37.0

FROM lego_sqlite_baby AS lego_sqlite_v3_38_2_original
WORKDIR /root/sqlite
WORKDIR /root/bld_original
RUN CC=clang-12 CXX=clang++-12 /root/sqlite/configure
RUN make install -j20 DESTDIR=/root/bin_original

FROM lego_sqlite_baby AS lego_sqlite_v3_38_2_cov
WORKDIR /root/sqlite
WORKDIR /root/bld_coverage
RUN CC=clang-12 CXX=clang++-12 \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    /root/sqlite/configure
RUN make install -j20 DESTDIR=/root/bin_coverage

FROM lego_sqlite_v3_38_2_cov AS lego_sqlite_sqlsmith
COPY --from=sqlsmith_bld /root/sqlsmith                 /root/sqlsmith
WORKDIR /root/bld_coverage
RUN make install -j20
RUN apt remove -y libsqlite3-dev
WORKDIR /root/sqlsmith
RUN autoreconf -i
RUN CC=clang-12 CXX=clang++-12 \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    ./configure
RUN make -j20

FROM lego_sqlite_baby AS lego_sqlite_v_3_38_2_aflpp
WORKDIR /root/sqlite
WORKDIR /root/bld_afl_perf
RUN CC=/root/AFLplusplus/afl-clang-fast \
    CXX=/root/AFLplusplus/afl-clang-fast++ \
    CFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    CXXFLAGS="-fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation" \
    LDFLAGS="-fprofile-instr-generate -fcoverage-mapping" \
    /root/sqlite/configure
RUN make install -j20 DESTDIR=/root/bin_afl_perf

FROM lego_sqlite_baby AS lego_sqlite_v_3_38_2_afl
COPY --from=ubuntu_with_afl /root/afl /root/afl
WORKDIR /root/sqlite
WORKDIR /root/bld_afl_perf__
RUN CC=/root/afl/afl-clang-fast CXX=/root/afl/afl-clang-fast++ /root/sqlite/configure
RUN make install DESTDIR=/root/bin_afl_perf__ -j20
# WORKDIR /root/bld_lto
# RUN CC=/root/AFLplusplus/afl-clang-lto \
#     CXX=/root/AFLplusplus/afl-clang-lto++ \
#     /root/sqlite/configure --enable-debug
# RUN LSAN_OPTIONS=detect_leaks=0 AFL_USE_ASAN=1 make -j20
# # RUN make install -j20
# RUN make install -j20 DESTDIR=/root/bin_lto

FROM lego_sqlite_baby AS lego_sqlite_jdbc
COPY --from=sqlite_jdbc_src /root/sqlite-jdbc /root/sqlite-jdbc
RUN apt update
RUN apt install -y unzip
RUN apt install -y curl
WORKDIR /root/sqlite-jdbc
RUN sed -i 's/^Linux-x86_64_CCFLAGS.*/Linux-x86_64_CCFLAGS   := -Ilib\/inc_linux -I$(JAVA_HOME)\/include -Os -fPIC -m64 -fvisibility=hidden -fprofile-instr-generate -fcoverage-mapping -mllvm -runtime-counter-relocation/' /root/sqlite-jdbc/Makefile.common
RUN sed -i 's/^Linux-x86_64_CC.*gcc/Linux-x86_64_CC        := $(CROSS_PREFIX)clang-12/' /root/sqlite-jdbc/Makefile.common
RUN sed -i 's/^Linux-x86_64_LINKFLAGS.*/Linux-x86_64_LINKFLAGS := -shared -static-libgcc -fprofile-instr-generate -fcoverage-mapping/' /root/sqlite-jdbc/Makefile.common
RUN sed -i 's/^native-all.*/native-all: native/' Makefile
RUN sed -i 's/$(MVN) package/$(MVN) package -DskipTests/' Makefile
RUN make package

FROM lego_sqlite_baby AS lego_sqlite_sqlancer
COPY --from=sqlancer_src /root/sqlancer /root/sqlancer
WORKDIR /root/sqlancer
RUN mvn package -DskipTests

FROM lego_sqlite_baby AS lego_sqlite_squirrel
COPY --from=squirrel_src /root/squirrel /root/squirrel
WORKDIR /root/squirrel/SQLite/AFL
RUN make afl-fuzz

FROM lego_sqlite_baby AS LEGO_sqlite
COPY --from=lego_sqlite_v3_38_2_original  /root/bld_original    /root/bld_original
COPY --from=lego_sqlite_v3_38_2_original  /root/bin_original    /root/bin_original
COPY --from=lego_sqlite_v3_38_2_cov       /root/bin_coverage    /root/bin_coverage
COPY --from=lego_sqlite_v3_38_2_cov       /root/bld_coverage    /root/bld_coverage
COPY --from=lego_sqlite_v_3_38_2_aflpp    /root/bin_afl_perf    /root/bin_afl_perf
COPY --from=lego_sqlite_v_3_38_2_aflpp    /root/bld_afl_perf    /root/bld_afl_perf
COPY --from=lego_sqlite_jdbc              /root/sqlite-jdbc     /root/sqlite-jdbc
COPY --from=lego_sqlite_sqlancer          /root/sqlancer        /root/sqlancer
COPY --from=lego_sqlite_v_3_38_2_afl      /root/bin_afl_perf__  /root/bin_afl_perf__
COPY --from=lego_sqlite_v_3_38_2_afl      /root/bld_afl_perf__  /root/bld_afl_perf__
COPY --from=lego_sqlite_squirrel       /root/squirrel/     /root/squirrel

WORKDIR /root/
COPY driver.cpp                                         /root/target.cc

RUN /root/AFLplusplus/afl-clang-lto++ -fprofile-instr-generate -fcoverage-mapping -g /root/target.cc /root/bin_afl_perf/usr/local/lib/libsqlite3.a -o sqlite_driver -lpthread -ldl

COPY libclientnew.a                /root/libclientnew.a
COPY autodriver.cpp                /root/autodriver.cpp
COPY client_new.hh                 /root/client_new.hh

RUN /root/AFLplusplus/afl-clang-lto++ -fprofile-instr-generate -fcoverage-mapping -g /root/autodriver.cpp libclientnew.a -lpthread -ldl /root/bin_afl_perf/usr/local/lib/libsqlite3.a -o /root/autodriver

RUN useradd sqlite
RUN chmod a+r /root
RUN chmod a+x /root
RUN chmod a+x /tmp
RUN mkdir /root/out
RUN chmod 777 /root/
RUN mkdir /home/sqlite
RUN chown sqlite /home/sqlite
RUN cp -f /root/sqlite-jdbc/target/sqlite-jdbc-*.jar /root/sqlancer/target/lib/sqlite-jdbc-*.jar

COPY --from=lego_sqlite_sqlsmith /root/sqlsmith                 /root/sqlsmith
COPY fuzz_root/init_lib                                 /root/init_lib
COPY fuzz_root/pragma                                   /root/pragma                        
COPY squirrel.cpp.so                                    /root/squirrel.so
COPY trimmer.cpp.so                                     /root/trimmer.so
COPY merge.cpp.so                                       /root/merge.so
COPY clean_timeout.cpp.so                               /root/clean_timeout.so
COPY sqlsmith.cpp.so                                    /root/sqlsmith.so
COPY prestmt.cpp.so                                     /root/prestmt.so
COPY split_testcase_file.cpp.extension                  /root/split_testcase_file
COPY custom_mutator_tester.cpp.extension                /root/custom_mutator_tester
COPY fuzz_root/input                                    /root/input

COPY split_testcase_file.cpp.extension                  /root/split_testcase_file
COPY split_testcase_by_0.cpp.extension                  /root/split_testcase_by_0
COPY custom_mutator_tester.cpp.extension                /root/custom_mutator_tester
COPY show_case_db_status_metadata_version.cpp.extension /root/show_case_db_status_metadata_version
COPY custom_mutator_tester_double_file.cpp.extension    /root/custom_mutator_tester_double_file
# COPY show_case_db_status.cpp.extension                  /root/show_case_db_status
COPY analysis_testcase_metadata_version.cpp.extension   /root/analysis_testcase_metadata_version
COPY sqlite                                             /root/input-set
COPY container_scripts/sqlite/run_sqlsmith.sh                  /root/run_sqlsmith.sh
COPY container_scripts/sqlite/run_sqlancer.sh                  /root/run_sqlancer.sh
COPY container_scripts/sqlite/run_squirrel.sh                  /root/run_squirrel.sh
COPY container_scripts/sqlite/run_sqlmix.sh                    /root/run_sqlmix.sh
COPY container_scripts/sqlite/run_fuzz.sh                      /root/run_fuzz.sh
COPY container_scripts/run_fuzz_reorder_only.sh                /root/run_fuzz_reorder_only.sh
COPY container_scripts/run_fuzz_reorder_only_with_log.sh       /root/run_fuzz_reorder_only_with_log.sh
COPY container_scripts/run_fuzz_with_log.sh                    /root/run_fuzz_with_log.sh
RUN chmod 777 /root/*.sh

# AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 /root/AFLplusplus/afl-fuzz -M master -i /root/sqlite_testsuite/ -o /root/out -t 100 -- /root/sqlite_driver
# AFL_SHUFFLE_QUEUE=1 SQLSMITH_PATH=/root/sqlsmith/sqlsmith LD_PRELOAD=/root/bin_original/usr/local/lib/libsqlite3.so AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/sqlsmith.so /root/AFLplusplus/afl-fuzz -S sqlsmith -i /root/sqlite_testsuite/ -o /root/out -t 100 -- /root/sqlite_driver
# AFL_SHUFFLE_QUEUE=1 LD_PRELOAD=/root/bin_original/usr/local/lib/libsqlite3.so AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/squirrel.so:/root/trimmer.so:/root/prestmt.so /root/AFLplusplus/afl-fuzz -i /root/sqlite_testsuite/ -o /root/out -S squirrel -t 100 -- /root/sqlite_driver
# AFL_SHUFFLE_QUEUE=1 LD_PRELOAD=/root/bin_original/usr/local/lib/libsqlite3.so AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so:/root/trimmer.so:/root/prestmt.so /root/AFLplusplus/afl-fuzz -i /root/sqlite_testsuite/ -o /root/out -S merge -t 100 -- /root/sqlite_driver

# SQLSIM_UPPER_COV=1 SQLSIM_WHOLE_TESTCASE=1 SQLSIM_FOCUS_FILE=/root/out/testcase.sql SQLSIM_LIMIT_MERGE=1 AFL_SHUFFLE_QUEUE=1 LD_PRELOAD=/root/bin_original/usr/local/lib/libsqlite3.so AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_DISABLE_TRIM=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so /root/AFLplusplus/afl-fuzz -i /root/sqlite_testsuite/ -o /root/out -S merge -t 100 -- /root/sqlite_driver

# LD_PRELOAD=/root/bin_original/usr/local/lib/libsqlite3.so SQLSIM_WHOLE_TESTCASE=1 /root/AFLplusplus/afl-cmin -i /root/sqlite_testsuite/ -o /root/out/sqlite_testsuite_cmin -t 100000 -- /root/sqlite_driver

# SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 /root/AFLplusplus/afl-fuzz -M master -i /root/sqlite_testsuite/ -o /root/out -t 10 -- /root/sqlite_driver
# SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 LD_PRELOAD=/root/bin_original/usr/local/lib/libsqlite3.so AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/squirrel.so /root/AFLplusplus/afl-fuzz -i /root/sqlite_testsuite/ -o /root/out -S squirrel -t 10 -- /root/sqlite_driver
# SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 LD_PRELOAD=/root/bin_original/usr/local/lib/libsqlite3.so AFL_SHUFFLE_QUEUE=1 AFL_NO_AFFINITY=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so /root/AFLplusplus/afl-fuzz -i /root/sqlite_testsuite/ -o /root/out -S merge -t 10 -- /root/sqlite_driver

####################################
# LEGO postgresql version.         #
####################################
FROM ubuntu_with_aflpp AS lego_shenzhougauss

COPY files/gs21.zip  /root/gs21.zip
COPY files/gs22.zip  /root/gs22.zip

WORKDIR /root/

RUN apt  update
RUN apt -y install unzip

RUN unzip /root/gs21.zip
RUN unzip /root/gs22.zip

RUN apt  update
RUN apt -y install locales
RUN apt -y install libz-dev
RUN apt -y install bison
RUN apt -y install flex
RUN apt -y install tmux
RUN apt -y install gdb
RUN apt -y install fish
RUN apt -y install emacs
RUN apt -y install psmisc
RUN apt -y install libmysqlclient-dev
RUN apt -y install libpq-dev
RUN apt -y install sudo
RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales

# COPY driver.cpp                    /root/target.cc
COPY autodriver.cpp                /root/autodriver.cpp
COPY client_new.hh                 /root/client_new.hh
COPY libclientnew.a                /root/libclientnew.a

WORKDIR /root
RUN /root/AFLplusplus-LEGO/afl-clang-fast++ \
    -I/usr/local/pgsql/include/ \
    /root/autodriver.cpp \
    $(LEGO_MAP_SIZE_DEFAULT_VALUE=263000 /root/make_driver_help_object.sh "") \
    -o autodriver \
    -L/usr/local/pgsql/lib/ -lpq libclientnew.a -lpthread
RUN ln -s /usr/local/pgsql/lib/libpq.so /usr/local/lib/libpq.so

RUN useradd postgres
RUN chmod 777 /root
RUN mkdir /home/postgres
RUN chown postgres /home/postgres

# COPY fuzz_root/input                            /root/input
# COPY fuzz_root/init_lib/                        /root/fuzzing/fuzz_root/postgres_initlib/
# COPY fuzz_root/safe_generate_type               /root/fuzzing/fuzz_root/
# COPY fuzz_root/global_data_lib                  /root/fuzzing/fuzz_root/

COPY container_scripts/shenzhougauss/sqlsim_restart_pg.sh        /root/sqlsim_restart_pg.sh
COPY container_scripts/shenzhougauss/sqlsim_client_init_pg.sh    /root/sqlsim_client_init_pg.sh
COPY container_scripts/shenzhougauss/sqlsim_kill_pg.sh           /root/sqlsim_kill_pg.sh
COPY container_scripts/shenzhougauss/sqlsim_client_kill_pg.sh    /root/sqlsim_client_kill_pg.sh
COPY container_scripts/shenzhougauss/run_fuzz.sh                 /root/run_fuzz.sh
COPY container_scripts/run_fuzz_reorder_only.sh                  /root/run_fuzz_reorder_only.sh
COPY shenzhougauss                                               /root/input-set

RUN chmod 777 /root/*.sh

# COPY squirrel.cpp.so                                    /root/squirrel.so
# COPY trimmer.cpp.so                                     /root/trimmer.so
COPY merge.cpp.so                                       /root/merge.so
COPY clean_timeout.cpp.so                               /root/clean_timeout.so
# COPY sqlsmith.cpp.so                                    /root/sqlsmith.so
# COPY prestmt.cpp.so                                     /root/prestmt.so

COPY split_testcase_file.cpp.extension                  /root/split_testcase_file
COPY split_testcase_by_0.cpp.extension                  /root/split_testcase_by_0
COPY custom_mutator_tester.cpp.extension                /root/custom_mutator_tester
COPY show_case_db_status_metadata_version.cpp.extension /root/show_case_db_status_metadata_version
COPY custom_mutator_tester_double_file.cpp.extension    /root/custom_mutator_tester_double_file
# COPY show_case_db_status.cpp.extension                  /root/show_case_db_status
COPY analysis_testcase_metadata_version.cpp.extension   /root/analysis_testcase_metadata_version
COPY merge_testcase_to_one.cpp.extension                /root/merge_testcase_to_one
COPY container_scripts/run_fuzz_reorder_only.sh                /root/run_fuzz_reorder_only.sh
COPY container_scripts/run_fuzz_reorder_only_with_log.sh       /root/run_fuzz_reorder_only_with_log.sh
COPY container_scripts/run_fuzz_with_log.sh                    /root/run_fuzz_with_log.sh
COPY analysis_semantic_error_in_log.cpp.extension       /root/analysis_semantic_error_in_log.cpp

RUN chmod 777 /root/*.sh 
RUN usermod -g root postgres

FROM ubuntu_with_aflpp AS ubuntu_with_aflpp_and_go
WORKDIR /root/AFLplusplus
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make clean
RUN sed -i "s/#define MAP_SIZE_POW2 *16/#define MAP_SIZE_POW2 20/g" /root/AFLplusplus/include/config.h
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make

WORKDIR /root/AFLplusplus/qemu_mode
RUN apt update
RUN apt install -y ninja-build
RUN apt install -y gcc
RUN apt install -y g++
RUN apt install -y pkg-config
RUN apt install -y libglib2.0-dev
RUN /root/AFLplusplus/qemu_mode/build_qemu_support.sh
RUN apt install -y unixodbc
RUN apt install -y tmux
RUN apt install -y fish
RUN apt install -y psmisc
RUN apt install -y curl

WORKDIR /root/
RUN curl -L https://go.dev/dl/go1.18.2.linux-amd64.tar.gz -o go1.18.2.linux-amd64.tar.gz
RUN tar -C /usr/local -xzf go1.18.2.linux-amd64.tar.gz
ENV PATH=$PATH:/usr/local/go/bin

RUN apt update 
RUN apt -y install autoconf

WORKDIR /root/go

FROM ubuntu_with_aflpp_and_go AS LEGO_cockroach
WORKDIR /root/go
RUN git clone https://github.com/cockroachdb/cockroach.git cockroach
WORKDIR /root/go/cockroach
RUN make
RUN go mod vendor
RUN make build

FROM ubuntu_with_aflpp_and_go AS LEGO_tidb
WORKDIR /root/go
RUN git clone https://github.com/pingcap/tidb.git tidb
WORKDIR /root/go/tidb
RUN make

RUN apt update 
RUN apt -y install libboost-regex-dev
RUN apt -y install libmysqlclient-dev
RUN apt -y install mysql-client 
RUN apt -y install libiodbc2-dev
RUN apt -y install iodbc
RUN apt -y install odbcinst
RUN apt -y install unixodbc-dev
# RUN cp /usr/include/iodbc/* /usr/include/

WORKDIR /root/

RUN git clone https://github.com/mariadb-corporation/mariadb-connector-odbc.git

WORKDIR /root/mariadb-connector-odbc/bld
RUN cmake ..
RUN make -j20
WORKDIR /root/

COPY tidb                                         /root/input-set
COPY container_scripts/tidb/reset_lv2.sh /root/reset_lv2.sh

COPY autodriver.cpp                               /root/autodriver.cpp
COPY libclientnew.a                               /root/libclientnew.a
RUN LEGO_MAP_SIZE_DEFAULT_VALUE=263000 \
    /root/AFLplusplus-LEGO/afl-clang-fast++ \
    $(LEGO_MAP_SIZE_DEFAULT_VALUE=263000 bash ./make_driver_help_object.sh) -g \
    /root/autodriver.cpp -lpthread \
    /root/libclientnew.a \
    -lodbc -o /root/autodriver
COPY merge.cpp.so                                       /root/merge.so
COPY container_scripts/tidb/run_fuzz.sh                 /root/run_fuzz.sh

RUN chmod u+x /root/*.sh

FROM ubuntu_with_aflpp AS LEGO_ydb
RUN apt update
RUN apt -y install sudo
RUN wget -O - https://apt.llvm.org/llvm-snapshot.gpg.key | sudo apt-key add -
RUN wget -O - https://apt.kitware.com/keys/kitware-archive-latest.asc | sudo apt-key add -
RUN echo 'deb http://apt.kitware.com/ubuntu/ focal main' | sudo tee /etc/apt/sources.list.d/kitware.list >/dev/null
RUN echo 'deb http://apt.llvm.org/focal/ llvm-toolchain-focal main' | sudo tee /etc/apt/sources.list.d/llvm.list >/dev/null
RUN apt-get -y install git cmake python python3-pip ninja-build antlr3 m4 clang-12 lld-12 libidn11-dev libaio1 libaio-dev
RUN pip install conan

WORKDIR /root/ydbwork
RUN git clone https://github.com/ydb-platform/ydb.git
RUN mkdir build && \
    cd build && \
    CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ \
    cmake -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_TOOLCHAIN_FILE=../ydb/clang.toolchain ../ydb && \
    ninja

FROM ubuntu_with_aflpp AS LEGO_yugabytedb
RUN git clone https://github.com/yugabyte/yugabyte-db.git
RUN apt update
RUN apt -y install python3.8-venv
RUN apt -y install uuid-dev libbz2-dev libreadline-dev 
RUN apt -y install maven ninja-build
RUN apt -y install cmake curl rsync python3-pip
RUN apt -y install python3-venv zip autoconf libtool
RUN apt -y install pkg-config libicu-dev 
RUN apt -y install bison flex libncurses5-dev
RUN apt -y install pip
RUN apt -y install locales
RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales
WORKDIR /root/yugabyte-db
RUN YB_COMPILER_TYPE=clang12 ./yb_build.sh

FROM ubuntu_with_aflpp AS LEGO_oceanbase
RUN git clone https://github.com/oceanbase/oceanbase.git
RUN apt -y install git wget 
RUN apt -y install rpm rpm2cpio
RUN apt -y install cpio make 
RUN apt -y install build-essential binutils m4

FROM ubuntu_with_aflpp AS lego_tdengine_baby
COPY --from=tdengine_src /root/tdengine /root/tdengine
WORKDIR /root/tdengine/debug
RUN sed -i "s/(void\*\*)(ptr)/(unsigned long*)(ptr)/" /root/tdengine/source/os/src/osAtomic.c

FROM lego_tdengine_baby AS lego_tdengine_afl_inst_no_asan

RUN CFLAGS="-Wno-everything" CC=/root/AFLplusplus/afl-clang-fast cmake ..
RUN make -j10
RUN make install -j10

FROM lego_tdengine_baby AS lego_tdengine_afl_inst_with_asan

RUN AFL_USE_ASAN=1 CFLAGS="-Wno-everything" CC=/root/AFLplusplus/afl-clang-fast cmake ..
RUN AFL_USE_ASAN=1 make -j10
RUN make install -j10

FROM lego_tdengine_afl_inst_no_asan AS LEGO_tdengine
COPY --from=lego_tdengine_afl_inst_with_asan    /usr/bin/taosd   /usr/bin/taosd

WORKDIR /root/
COPY container_scripts/tdengine/run_tdengine.sh                    /root/run_tdengine.sh

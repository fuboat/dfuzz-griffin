#!/bin/bash

export SQLSIM_RESET_LEVEL1_STMTS="END; COMMIT; DROP DATABASE FUCK; CREATE DATABASE FUCK; USE FUCK"
export SQLSIM_RESET_LEVEL1_STMT_DELIMITER=";"

export SQLSIM_ODBC_CONN_CMD="Driver=/root/mariadb-connector-odbc/bld/libmaodbc.so;SERVER=127.0.0.1;Port=7777;UID=root;DATABASE=mysql"
export SQLSIM_RESET_LEVEL2_CMD="/root/reset_lv2.sh 7777"
export SQLSIM_RESET_LEVEL3_CMD="/root/reset_lv2.sh 7777"
export SQLSIM_KILL_SERVER="/root/killserver.sh 7777"
export SQLSIM_DISABLE_STARTUP_RESTART=1
export SQLSIM_CHECK_PORT=7777
# export SQLSIM_CASE_WITH_TOKEN=1
export SQLSIM_ERROR_CODE_MODE=1

export SQLSIM_TARGET_ENV='SQLSIM_ODBC_CONN_CMD="Driver=/root/mariadb-connector-odbc/bld/libmaodbc.so;SERVER=127.0.0.1;Port=8888;UID=root;DATABASE=mysql" SQLSIM_RESET_LEVEL2_CMD="/root/reset_lv2.sh 8888" SQLSIM_RESET_LEVEL3_CMD="/root/reset_lv2.sh 8888" SQLSIM_KILL_SERVER="/root/killserver.sh 8888" SQLSIM_DISABLE_STARTUP_RESTART="1" SQLSIM_CHECK_PORT="8888"'
# export SQLSIM_TARGET_ENV='SQLSIM_ODBC_CONN_CMD="Driver=/root/mariadb-connector-odbc/bld/libmaodbc.so;SERVER=127.0.0.1;Port=8888;UID=root;DATABASE=mysql" SQLSIM_RESET_LEVEL2_CMD="SQLSIM_USE_QEMU=1 /root/reset_lv2.sh 8888" SQLSIM_RESET_LEVEL3_CMD="SQLSIM_USE_QEMU=1 /root/reset_lv2.sh 8888" SQLSIM_KILL_SERVER="SQLSIM_USE_QEMU=1 /root/killserver.sh 8888" SQLSIM_DISABLE_STARTUP_RESTART="" SQLSIM_CHECK_PORT="8888"'

export SQLSIM_RESET_LEVEL1_TIMEOUT_MS="1000"
export SQLSIM_RESET_LEVEL2_TIMEOUT_MS="15000"
export SQLSIM_RESET_LEVEL3_TIMEOUT_MS="15000"

export SQLSIM_METADATA_QUERY_STMT='SELECT name, type, parentname
FROM (SELECT table_name as name, "TABLE" as type,
null as parentname
FROM information_schema.tables
WHERE UPPER(table_schema)=(select UPPER(database()))
UNION
SELECT column_name as name, column_type as type, table_name as parentname
FROM information_schema.columns
WHERE UPPER(table_schema)=(select UPPER(database()))
UNION
SELECT trigger_name as name, "TRIGGER" as type, null as parentname
FROM information_schema.triggers
WHERE UPPER(trigger_schema)=(select UPPER(database()))
UNION
SELECT index_name as name, "INDEX" as type, null as parentname
FROM information_schema.statistics
WHERE UPPER(table_schema)=(select UPPER(database()))) AS t'

export SQLSIM_TIMEOUT_MS=1000
export AFL_FAST_CAL=1 AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1
export SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 AFL_CUSTOM_MUTATOR_ONLY=1 SQLSIM_WHOLE_TESTCASE=1
export AFL_CUSTOM_MUTATOR_LIBRARY="/root/clean_timeout.cpp.so"

# "
# LEGO_MAP_SIZE_DEFAULT_VALUE=263000 \
#     /root/AFLplusplus-LEGO/afl-clang-fast++ \
#     $(LEGO_MAP_SIZE_DEFAULT_VALUE=263000 bash ./make_driver_help_object.sh) -g \
#     /root/autodriver.cpp -lpthread \
#     /root/libclientnew.a \
#     -lodbc -o /root/autodriver
# "
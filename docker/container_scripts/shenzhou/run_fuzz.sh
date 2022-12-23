#!/bin/bash

rm -rf /opt/ShenTong/odbs
mkdir /dev/shm/odbs
ln -s /dev/shm/odbs /opt/ShenTong/odbs
touch /dev/shm/split.db  /dev/shm/sqlsim.db
ln -s /dev/shm/split.db  /tmp/
ln -s /dev/shm/sqlsim.db /tmp/

export LD_LIBRARY_PATH=/opt/ShenTong/odbc/lib/
export SQLSIM_PORT=2007 SQLSIM_DBNAME=DUCK 
export SQLSIM_RESTART_CMD_SYNC_LV2="/root/reset_lv2.sh $SQLSIM_DBNAME $SQLSIM_PORT"
export SQLSIM_RESTART_CMD_SYNC_LV3="/root/reset_lv3.sh $SQLSIM_DBNAME $SQLSIM_PORT"
export SQLSIM_TIMEOUT_MS=1000

export SQLSIM_FUZZ_PORT=2006 SQLSIM_FUZZ_DBNAME=OMG
export SQLSIM_TARGET_ENV="\
SQLSIM_DISABLE_STARTUP_RESTART='' \
SQLSIM_PORT='$SQLSIM_FUZZ_PORT' \
SQLSIM_DBNAME='$SQLSIM_FUZZ_DBNAME' \
SQLSIM_CHECK_PORT='$SQLSIM_FUZZ_PORT' \
SQLSIM_RESTART_CMD_SYNC_LV2='SQLSIM_USE_QEMU=1 /root/reset_lv2.sh $SQLSIM_FUZZ_DBNAME $SQLSIM_FUZZ_PORT' \
SQLSIM_RESTART_CMD_SYNC_LV3='SQLSIM_USE_QEMU=1 /root/reset_lv3.sh $SQLSIM_FUZZ_DBNAME $SQLSIM_FUZZ_PORT'"
export AFL_FAST_CAL=1 AFL_NO_AFFINITY=1

export SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_WHOLE_TESTCASE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 \
AFL_CUSTOM_MUTATOR_ONLY=1 \
AFL_CUSTOM_MUTATOR_LIBRARY=/root/merge.so

/root/AFLplusplus/afl-fuzz -t 100000 -i /root/input-set -o /root/out -- /root/autodriver

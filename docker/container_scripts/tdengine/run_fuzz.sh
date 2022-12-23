#!/bin/bash

SQLSIM_TIMEOUT_MS=50 AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1 SQLSIM_RESET_LEVEL3_SCRIPT=/root/reset_level3.sh AFL_FAST_CAL=1 LD_PRELOAD=/root/libtaos.so.1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/wait_for_shmid.cpp.so:/root/merge_v2.cpp.so /root/AFLplusplus/afl-fuzz -i /root/input -o out -t 100000 -- /autodriver_v2

AFL_CRASH_EXITCODE=88 SQLSIM_TIMEOUT_MS=200 AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1 SQLSIM_RESET_LEVEL3_SCRIPT=/root/reset_level3.sh AFL_FAST_CAL=1 LD_PRELOAD=/root/libtaos.so.1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_
LIBRARY=/root/merge_v2.cpp.so /root/AFLplusplus/afl-fuzz -i /root/input -o out2 -t 100000 -- /autodriver_v3
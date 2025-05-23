#!/bin/bash

source /workspace/scripts/kill_samename_script.sh

# set afl shmid
# 最优先通过 /tmp/wait_for_shmid 处的 shmid 进行设置
if [[ -e /tmp/wait_for_shmid ]]
then
    shmid="$(cat /tmp/wait_for_shmid)"
    ipcs | grep " $shmid " || { echo "Shmid in /tmp/wait_for_shmid not exist. set to empty."; shmid=""; }
    if [[ ! -z $shmid ]]; then
        export __AFL_SHM_ID="$shmid"
    fi
fi 

while kill -9 $(pgrep -f /opt/dmdbms/bin/dmserver)
do
    echo "killing dmserver ..."
    sleep 0.5
done

while kill -9 $(pgrep -f /workspace/binaries/afl-qemu-trace)
do
    echo "killing dmserver ..."
    sleep 0.5
done

setsid /workspace/binaries/attaching_all_child /workspace/binaries/timeout -s 5000000 /workspace/binaries/afl-qemu-trace /opt/dmdbms/bin/dmserver /dm/data/DAMENG/dm.ini &

while ! env -i bash -c "HOME=root LD_LIBRARY_PATH=/opt/dmdbms/bin/ /usr/bin/isql dsnForFuzzer" < /dev/null
do
    echo "Waiting server starting ..."
    sleep 0.5
done

if [[ -z "$SQLSIM_DAMENG_INIT_SQL" ]]
then
    SQLSIM_DAMENG_INIT_SQL="CREATE TABLE x (x INT PRIMARY KEY); INSERT INTO x VALUES (0), (1);"
fi

echo "$SQLSIM_DAMENG_INIT_SQL" | tr ';' '\n' | env -i bash -c "HOME=root LD_LIBRARY_PATH=/opt/dmdbms/bin/ /usr/bin/isql dsnForFuzzer"

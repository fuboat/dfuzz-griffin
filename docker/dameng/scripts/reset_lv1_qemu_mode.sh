#!/bin/bash

# set afl shmid
# 最优先通过 /tmp/wait_for_shmid 处的 shmid 进行设置
if [[ -e /tmp/wait_for_shmid ]]
then
    shmid="$(cat /tmp/wait_for_shmid)"
    ipcs | grep " $shmid " || { echo "Shmid in /tmp/wait_for_shmid not exist. set to empty."; shmid=""; }
    if [[! -z $shmid ]]; then
        export __AFL_SHM_ID="$shmid"
    fi
fi 

while killall -9 dmserver
do
    echo "killing dmserver ..."
    sleep 0.5
done

while killall -9 afl-qemu-trace
do
    echo "killing dmserver ..."
    sleep 0.5
done

setsid /workspace/binaries/attaching_all_child /workspace/binaries/timeout -s 2000000 /workspace/binaries/afl-qemu-trace /opt/dmdbms/bin/dmserver /dm/data/DAMENG/dm.ini &

while ! LD_LIBRARY_PATH=/opt/dmdbms/bin/ isql dsnForFuzzer < /dev/null
do
    echo "Waiting server starting ..."
    sleep 0.5
done
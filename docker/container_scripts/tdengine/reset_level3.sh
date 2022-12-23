#!/bin/bash

kill -9 $(pidof taosd)
sleep 2
export AFL_MAP_SIZE=8388608
shm_id="$(cat /tmp/wait_for_shmid)"

if [[ ! -z "$shm_id" ]]
then
    export __AFL_SHM_ID="$shm_id"
fi

rm -rf /var/lib/taos/*
setsid taosd &
sleep 5
rm /var/lib/taos/mnode/wal/00000000000000000000.log
ln -s /dev/null /var/lib/taos/mnode/wal/00000000000000000000.log

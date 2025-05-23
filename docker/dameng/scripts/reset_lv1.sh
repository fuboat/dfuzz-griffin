#!/bin/bash

source /workspace/scripts/kill_samename_script.sh

while kill -9 $(pgrep -f  /opt/dmdbms/bin/dmserver)
do
    echo "killing dmserver ..."
    sleep 0.5
done

while kill -9 $(pgrep -f  /workspace/binaries/afl-qemu-trace)
do
    echo "killing dmserver ..."
    sleep 0.5
done

setsid /workspace/binaries/attaching_all_child /workspace/binaries/timeout -s 5000000 /opt/dmdbms/bin/dmserver /dm/data/DAMENG/dm.ini &

while ! env -i bash -c "HOME=root LD_LIBRARY_PATH=/opt/dmdbms/bin/ /usr/bin/isql dsnForFuzzer" < /dev/null
do
    echo "Waiting server starting ..."
    sleep 0.5
done
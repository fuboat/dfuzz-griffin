#!/bin/bash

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
#!/bin/bash

while killall -9 dmserver
do
    echo "killing dmserver ..."
    sleep 0.5
done

setsid /workspace/binaries/attaching_all_child /opt/dmdbms/bin/dmserver /dm/data/DAMENG/dm.ini &

while ! isql dsnForFuzzer < /dev/null
do
    echo "Waiting server starting ..."
    sleep 0.5
done
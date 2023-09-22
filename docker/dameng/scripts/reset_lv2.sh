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

cd /opt/dmdbms/bin
rm -rf /dm/data
rm -rf /dm/data/* /dm/data/.*
echo "\n\n" | ./dminit path=/dm/data

/workspace/scripts/reset_lv1.sh

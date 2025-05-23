#!/bin/bash

source /workspace/scripts/kill_samename_script.sh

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

cd /opt/dmdbms/bin
rm -rf /dm/data
rm -rf /dm/data/* /dm/data/.*
echo "\n\n" | ./dminit path=/dm/data

/workspace/scripts/reset_lv1.sh
/workspace/scripts/reset_lv1_qemu_mode.sh

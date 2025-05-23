#!/bin/bash

source /workspace/scripts/kill_samename_script.sh

datadir="$1"
port="$2"
exename="$3"

if [ -z "$datadir" ]; then
    echo "Usage: $0 <datadir> <port> <exename>"
    exit 1
fi

while kill -9 $(pgrep -f /opt/dmdbms/bin/"$exename")
do
    echo "killing dmserver ..."
    sleep 0.5
done

cd /opt/dmdbms/bin
rm -rf "$datadir"
rm -rf "$datadir"/* "$datadir"/.*
echo "\n\n" | ./dminit path="$datadir"

/workspace/scripts/reset_lv1_custom.sh "$datadir" "$port" "$exename"


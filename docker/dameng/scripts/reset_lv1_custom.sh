#!/bin/bash

if [[ -z "${SQLSIM_DAMENG_RESET_LOCK_HELD:-}" ]]; then
    exec 9>/tmp/dameng_reset.lock
    flock 9
    export SQLSIM_DAMENG_RESET_LOCK_HELD=1
fi

source /workspace/scripts/kill_samename_script.sh

datadir="$1"
port="$2"
exename="$3"

while kill -9 $(pgrep -f  /opt/dmdbms/bin/"$exename")
do
    echo "killing dmserver ..."
    sleep 0.5
done

ln -s /opt/dmdbms/bin/dmserver /opt/dmdbms/bin/"$exename"

mkdir -p /workspace/logs2/
export OUTPUT_PATH_OF_FORCE_EXIT='/workspace/logs2/griffin.log'
export SCRIPT_AFTER_FORCE_EXIT='/workspace/scripts/script_after_force_exit_for_validation.sh'

filename="$datadir"/DAMENG/dm.ini
sed -i 's/PORT_NUM *= *5236/PORT_NUM='"$port"'/' "$filename"
setsid /opt/dmdbms/bin/"$exename" "$datadir"/DAMENG/dm.ini > /workspace/logs2/dmserver.log 2>&1 &

while ! timeout 2s env -i bash -c "HOME=/root LD_LIBRARY_PATH=/opt/dmdbms/bin/ /usr/bin/isql dsnForValidation" < /dev/null > /dev/null 2> /dev/null
do
    echo "Waiting server starting ..."
    sleep 0.5
done

if [[ -z "$SQLSIM_DAMENG_INIT_SQL" ]]
then
    SQLSIM_DAMENG_INIT_SQL="CREATE TABLE x (x INT PRIMARY KEY); INSERT INTO x VALUES (0), (1);"
fi

echo "$SQLSIM_DAMENG_INIT_SQL" | tr ';' '\n' | env -i bash -c "HOME=/root LD_LIBRARY_PATH=/opt/dmdbms/bin/ /usr/bin/isql dsnForValidation"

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
./dminit path="$datadir" \
  SYSDBA_PWD="${SQLSIM_DAMENG_SYSDBA_PWD:-Sysdba123}" \
  SYSAUDITOR_PWD="${SQLSIM_DAMENG_SYSAUDITOR_PWD:-Sysaudit123}"

/workspace/scripts/reset_lv1_custom.sh "$datadir" "$port" "$exename"

#!/bin/bash

port="$1"

ori_bin_path=/root/go/tidb/bin/tidb-server

ln -s /root/AFLplusplus/afl-qemu-trace /root/AFLplusplus/qemu_$port
ln -s $ori_bin_path                    /root/go/tidb/bin/db_$port

exec_cmd="????"

if [[ ! -z $SQLSIM_USE_QEMU ]]
then
    exec_cmd="/root/AFLplusplus/qemu_$port $ori_bin_path"
else
    exec_cmd=/root/go/tidb/bin/db_$port
fi

exec_path=$exec_cmd

killall -9 $(basename $exec_path)
rm -rf /dev/shm/dbdir_$port
setsid $exec_cmd -P $port -path /dev/shm/dbdir_$port -status $((port+1)) &
if [[ ! -z $SQLSIM_USE_QEMU ]]
then
    sleep 10
else
    sleep 3
fi

echo "CREATE DATABASE fuck" | mysql --protocol=tcp --port=$port

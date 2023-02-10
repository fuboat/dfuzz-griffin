#!/bin/bash

dbname=$1
port=$2

if [[ -z $dbname ]]
then 
echo "please set $1 as dbname."
fi

if [[ -z $port ]]
then
echo "please set $2 as port number."
fi

if [[ ! -z $SQLSIM_USE_QEMU ]]
then
    ln -s /root/AFLplusplus/afl-qemu-trace /root/AFLplusplus/qemu_$dbname
    exec_cmd="/root/AFLplusplus/qemu_$dbname /opt/ShenTong/bin/oscar"
else
    ln -s /opt/ShenTong/bin/oscar          /opt/ShenTong/bin/oscar_$dbname
    exec_cmd="/opt/ShenTong/bin/oscar_$dbname"
fi

exec_path=$exec_cmd

killall $exec_path
export SZ_OSCAR_HOME=/opt/ShenTong

if [[ ! -z $SQLSIM_RESET_LEVEL3 ]]
then
    echo "drop database $dbname;" | /opt/ShenTong/bin/oscar
    rm -rf /opt/ShenTong/admin/$dbname.*
    rm -rf /opt/ShenTong/odbs/$dbname
    echo "create database $dbname;" | /opt/ShenTong/bin/oscar
    /opt/ShenTong/bin/oscar -o restrict -d $dbname -P $port
    echo 'ENABLE_NATIVE_AIO=FALSE' > /opt/ShenTong/admin/$dbname.conf
fi

setsid $exec_cmd -o normal -d \
       $dbname -P $port &
sleep 10

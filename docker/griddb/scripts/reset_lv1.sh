#!/bin/bash

while killall -9 gsserver
do
    echo "killing server..."
done

setsid /workspace/binaries/attaching_all_child /root/griddb_build/root/griddb/bin/gs_startnode &

sleep 5

/root/griddb_build/root/griddb/bin/gs_joincluster -c test -u admin/admin
echo "create database w;" | /root/sqlline/bin/sqlline -d com.toshiba.mwcloud.gs.sql.Driver -u "jdbc:gs://127.0.0.1:20001/test/public" -n admin -p admin
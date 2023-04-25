#!/bin/bash

# start the oceanbase
setsid /root/boot/_boot &


# wait the server start...
while ! obclient --port=2881 --protocol=tcp <<< "create database test0;" > /dev/null 2>&1
do
    echo "wait observer finish starting ..."
    sleep 3
done

echo "observer start finished."

# write the create database script.
rm -rf /tmp/createdb.sql
for ((i=1;i<100000;++i))
do
    echo "create database test$i;" >> /tmp/createdb.sql
done 

echo "creating database..."

# run the script.
obclient --port=2881 --protocol=tcp < /tmp/createdb.sql

#!/bin/bash

[[ -n $GRIFFIN_CONTAINER ]] || { echo "the script should run in griffin docker container."; exit 1; }

set -e

# kill old observer
while killall -9 observer
do
    echo "waiting observer being killed ..."
done


# mount the oceanbase running dir
umount /root/oceanbase_plat/proc    || true
umount /root/oceanbase_plat/sys     || true 
umount /root/oceanbase_plat/dev     || true 

mount -t proc proc /root/oceanbase_plat/proc
mount --rbind /sys /root/oceanbase_plat/sys
mount --rbind /dev /root/oceanbase_plat/dev


# start the oceanbase instance
setsid chroot /root/oceanbase_plat/    /root/boot/_boot &
while ! isql dsnForFuzzer < /dev/null > /dev/null 2> /dev/null
do
    echo "waiting server start ..." || true
    sleep 1
done


# create 10000 database
rm /tmp/create_db.sql || true
for ((x=0;x<100000;++x))
do
    echo "create database test$x;" >> /tmp/create_db.sql
done
isql dsnForFuzzer < /tmp/create_db.sql


# kill the oceanbase instance
while killall -9 observer
do
    echo "waiting observer being killed ..." || true
done


# backup the oceanbase instance
rm -rf /root/oceanbase_plat/root/ob/store-backup/ || true
cp -r /root/oceanbase_plat/root/ob/store /root/oceanbase_plat/root/ob/store-backup

# find -type f -newermt "2023-04-08 18:23:08"

# rm /tmp/timestamp
# touch /tmp/timestamp
# find -type f -newer /tmp/timestamp -exec cp
# find -type f -newermt "2023-04-08 18:23:08" -exec cp /root/oceanbase_plat/root/ob-backup/{} /tmp/ \;

cp /root/bin_original/src/observer/observer /root/oceanbase_plat/root/ob/bin/
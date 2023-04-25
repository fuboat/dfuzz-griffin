#!/bin/bash

while killall -9 observer
do
    echo "waiting old observer instance to be killed..."
done

chroot /root/oceanbase_plat/ bash -c "
cd /root/ob/
export LD_LIBRARY_PATH=/root/ob/lib:
/root/ob/bin/observer -r 127.0.0.1:2882:2881 -p 2881 -P 2882 -z zone1 -n obcluster -c 1 -d /root/ob/store -i lo -l INFO
"

while ! isql dsnForFuzzer < /dev/null > /dev/null 2> /dev/null
do
    echo "waiting server start ..."
    sleep 1

    if ! pgrep observer 
    then
        echo "server start failed."
        break
    fi
done

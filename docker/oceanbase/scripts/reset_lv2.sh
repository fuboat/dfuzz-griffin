#!/bin/bash

set -e

# kill old observer
while killall -9 observer
do
    echo "waiting observer being killed ..."
done

rm -rf /root/oceanbase_plat/root/ob/store
cp -r /root/oceanbase_plat/root/ob/store-backup /root/oceanbase_plat/root/ob/store

# restore the 
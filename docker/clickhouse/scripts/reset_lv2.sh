#!/bin/bash

# if [[ -e /tmp/wait_for_shmid ]]
# then
#     export __AFL_SHM_ID=$(cat /tmp/wait_for_shmid)
# fi
export AFL_MAP_SIZE=8388608
PREFIX_PATH=/
TARGET_BINARY=/workspace/binaries/clickhouse_aflpp
PORT_NUMBER=8123
TCP_NUMBER=9099

# ## log fuzzing info
# log_dir=/workspace/log/dbms_error_log/$(date +"%Y%m%d_%Hh%Mm%Ss")
# mkdir -p "$log_dir"/
# mv /var/log/clickhouse-server/* "$log_dir"
# cp /root/*.log "$log_dir"

while kill -9 $(cat $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid)
do
    echo "kill process ING..."
done

rm -rf $PREFIX_PATH/etc/clickhouse* $PREFIX_PATH/var/*/clickhouse*
echo "set timeout -1
spawn $TARGET_BINARY  install --prefix=$PREFIX_PATH
expect "password"
"'send "\r"
'"interact" | expect
chown -R clickhouse $PREFIX_PATH/etc/clickhouse* $PREFIX_PATH/var/*/clickhouse*
sed "s/8123/$PORT_NUMBER/" -i $PREFIX_PATH/etc/clickhouse-server/config.xml
# /usr/local/workspace/binaries/clickhouse/usr/bin/clickhouse start --prefix=/usr/local/workspace/binaries/clickhouse/
(setsid /workspace/binaries/attaching_all_child sudo -E -u clickhouse $PREFIX_PATH/usr/bin/clickhouse-server --config-file $PREFIX_PATH/etc/clickhouse-server/config.xml --pid-file $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid -- --http_port=$PORT_NUMBER --tcp_port=$TCP_NUMBER &)
sleep 6
setsid cpulimit -p "$(cat $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid)" -m -l 200 -k &
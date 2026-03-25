#!/bin/bash

script_name=$(basename $0) # 获取脚本名

# 获取除当前实例外的所有相同脚本的PID
pids=$(pidof -x $script_name | sed "s/$$//g")

# 如果找到了正在运行的实例，则杀死它们
if [ ! -z "$pids" ]; then
    echo "Killing the following process: $pids"
    while kill -9 $pids
    do
        echo "kill existing script..."
    done
fi

# 在这里写下脚本的主要内容
echo "Running script..."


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

### change port; disable log;
sed "s/8123/$PORT_NUMBER/"                        -i $PREFIX_PATH/etc/clickhouse-server/config.xml
sed "s|<level>trace</level>|<level>none</level>|" -i $PREFIX_PATH/etc/clickhouse-server/config.xml

# /usr/local/workspace/binaries/clickhouse/usr/bin/clickhouse start --prefix=/usr/local/workspace/binaries/clickhouse/
(setsid /workspace/binaries/attaching_all_child \
/workspace/binaries/timeout -s 2000000 \
sudo -E -u clickhouse \
$PREFIX_PATH/usr/bin/clickhouse-server \
--config-file $PREFIX_PATH/etc/clickhouse-server/config.xml \
--pid-file $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid \
-- --http_port=$PORT_NUMBER --tcp_port=$TCP_NUMBER &)

while echo "select 1;" | isql clickhouseproxy -v 2>&1 | grep ERROR
do 
### If the grep ERROR command succeed, it means the server do not finish starting.
### Wait it.
    sleep 0.5
done

setsid cpulimit -p "$(cat $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid)" -l 200 -k &

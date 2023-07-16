#!/bin/bash

# if [[ -e /tmp/wait_for_shmid ]]
# then
#     export __AFL_SHM_ID=$(cat /tmp/wait_for_shmid)
# fi
export AFL_MAP_SIZE=8388608
PREFIX_PATH=/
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

rm -rf $PREFIX_PATH/var/lib/clickhouse/{*,.*}
rm -rf $PREFIX_PATH/var/log/clickhouse-server/{*,.*}

(setsid /workspace/binaries/attaching_all_child \
/workspace/binaries/timeout -s 2000000 \
sudo -E -u clickhouse $PREFIX_PATH/usr/bin/clickhouse-server \
--config-file $PREFIX_PATH/etc/clickhouse-server/config.xml \
--pid-file $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid \
-- --http_port=$PORT_NUMBER --tcp_port=$TCP_NUMBER &)

while echo "select 1;" | isql clickhouseproxy -v 2>&1 | grep ERROR
do 
### If the grep ERROR command succeed, it means the server do not finish starting.
### Wait it.
    sleep 0.5
done

setsid cpulimit -p "$(cat $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid)" -m -l 200 -k &
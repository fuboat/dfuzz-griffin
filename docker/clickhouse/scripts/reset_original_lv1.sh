#!/bin/bash

PREFIX_PATH=/usr/local/workspace/binaries/clickhouse/
PORT_NUMBER=10000
TCP_NUMBER=10001

while kill -9 "$(cat $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid)"
do
    echo "kill process ING..."
done

(setsid sudo -E -u clickhouse $PREFIX_PATH/usr/bin/clickhouse-server --config-file $PREFIX_PATH/etc/clickhouse-server/config.xml --pid-file $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid -- --http_port=$PORT_NUMBER --tcp_port=$TCP_NUMBER &)
sleep 6
setsid cpulimit -p "$(cat $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid)" -m -l 200 -k &

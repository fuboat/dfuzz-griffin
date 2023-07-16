#!/bin/bash

PREFIX_PATH=/usr/local/workspace/binaries/clickhouse/
TARGET_BINARY=/workspace/binaries/clickhouse_original
PORT_NUMBER=10000
TCP_NUMBER=10001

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
(setsid /workspace/binaries/timeout -s 2000000 \
sudo -E -u clickhouse \
$PREFIX_PATH/usr/bin/clickhouse-server \
--config-file $PREFIX_PATH/etc/clickhouse-server/config.xml \
--pid-file $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid \
-- --http_port=$PORT_NUMBER --tcp_port=$TCP_NUMBER &)

while echo "select 1;" | isql clickhouseproxy2 -v 2>&1 | grep ERROR
do 
### If the grep ERROR command succeed, it means the server do not finish starting.
### Wait it.
    sleep 0.5
done 

setsid cpulimit -p "$(cat $PREFIX_PATH/var/run/clickhouse-server/clickhouse-server.pid)" -m -l 200 -k &

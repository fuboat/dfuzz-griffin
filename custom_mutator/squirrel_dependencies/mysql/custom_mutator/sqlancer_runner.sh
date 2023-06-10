#!/bin/bash

mysqld_path=/root/bin_original/usr/local/mysql/bin/mysqld
mysql_path=/root/bin_original/usr/local/mysql/bin/mysql
mysql_init_command=/root/mysqld_init.sh

mysql_start_command="$mysqld_path -uroot"

$mysql_init_command
sleep 1
$mysqld_path -uroot &
sleep 3
echo "SET global log_output = 'FILE';\
SET global general_log_file = '/tmp/mysql_general.log';\
SET global general_log = 1;" | $mysql_path -uroot
java -jar /root/sqlancer/target/sqlancer-1.1.0.jar \
     --host=127.0.0.1 --port=3306 --username=root --password="" \
     --random-string-generation=NUMERIC --num-threads=1 \
     --num-tries=1000 --num-queries=1000000  mariadb

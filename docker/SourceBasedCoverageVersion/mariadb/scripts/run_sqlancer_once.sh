#!/bin/bash

# 该脚本假设 mariadb 已经启动完毕。执行sqlancer。如果想要设置执行 sqlancer 的时长的话，则用 timeout 10m ./run_sqlancer_once.sh 的方式来调用该脚本。

java -jar /root/sqlancer/target/sqlancer-2.0.0.jar --random-string-generation=NUMERIC --username=root --port=3306 --password="" --num-threads=1 mariadb

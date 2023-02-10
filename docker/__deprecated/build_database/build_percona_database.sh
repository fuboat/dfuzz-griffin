#!/bin/bash

docker run -m 40G --cpus=10 --name percona -p 3307:3306 --log-opt max-size=50m -e MYSQL_ROOT_PASSWORD="123456" -d percona
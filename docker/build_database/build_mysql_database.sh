#!/bin/bash

docker run -m 40G --cpus=10 --name mysql -p 3306:3306 --log-opt max-size=50m -e MYSQL_ROOT_PASSWORD="123456" -d mysql
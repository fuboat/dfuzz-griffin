#!/bin/bash

docker pull clickhouse/clickhouse-server:22.11.1.1360
docker run -m 40gb --cpus=20 --name clickhouse --log-opt max-size=50m -d -p 8123:8123 clickhouse/clickhouse-server:22.11.1.1360
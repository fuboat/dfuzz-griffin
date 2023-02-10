#!/bin/bash

docker pull pingcap/tidb
docker run -m 40gb --cpus=20 --name tidb -d --log-opt max-size=50m -p 4000:4000 pingcap/tidb
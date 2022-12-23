#!/bin/bash

docker pull oceanbase/oceanbase-ce:4.0.0.0
docker run -m 40gb --cpus=20 --log-opt max-size=50m -e MINI_MODE=1 -d -v /lvm-docker:/root/ob -p 2881:2881 --name oceanbase oceanbase/oceanbase-ce:4.0.0.0
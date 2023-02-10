#!/bin/bash

cd "$(dirname "$0")" || exit 1
mkdir -p vastbase/download/
wget "https://cloud.tsinghua.edu.cn/f/945abdf0a7714527a3de/?dl=1" \
    -O vastbase/download/Vastbase-G100-installer-2.2_Build_5.83-centos_7-x86_64-20220218.tar --no-check-certificate
wget "https://cloud.tsinghua.edu.cn/f/6fce5329ecc745f0923a/?dl=1" \
    -O vastbase/download/vastbase --no-check-certificate
wget "https://cloud.tsinghua.edu.cn/f/03c3a74d3d18453ba515/?dl=1" \
    -O vastbase/download/vastbase_init.zip --no-check-certificate
wget "https://cloud.tsinghua.edu.cn/f/d2730cde9a864c1e8771/?dl=1" \
    -O vastbase/download/vastbase-v2 --no-check-certificate
wget "https://cloud.tsinghua.edu.cn/f/f400670efcd84be6bc60/?dl=1" \
    -O vastbase/download/vastbase-v3 --no-check-certificate
wget "https://cloud.tsinghua.edu.cn/f/7714e60ee90e49ec8a93/?dl=1" \
    -O vastbase/download/vastbase-v7 --no-check-certificate

cd vastbase || exit 1
DOCKER_BUILDKIT=1 docker build -t vastbase .
docker run -it -m 40gb --cpus=20 --log-opt max-size=50m -p 5432:5432 -v /lvm-docker/vastbase-dir:/dbdata/ -d --name vastbase vastbase
docker exec -it vastbase bash -c 'echo \'export LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu/:$LD_LIBRARY_PATH\' >> /home/vastbase/.bashrc'
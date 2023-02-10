#!/bin/bash

set -e
wget "https://cloud.tsinghua.edu.cn/f/71c733a6499f4a938cef/?dl=1" \
    -O oracle-database/OracleDatabase/SingleInstance/dockerfiles/21.3.0/LINUX.X64_213000_db_home.zip
cd oracle-database/OracleDatabase/SingleInstance/dockerfiles/
DOCKER_BUILDKIT=1 ./buildContainerImage.sh -e -v 21.3.0

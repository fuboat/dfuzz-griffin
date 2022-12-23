#!/bin/bash

wget "https://cloud.tsinghua.edu.cn/f/d67ef9281f2e40819809/?dl=1" \
    -O dm/dm8_20220822_rev166351_x86_rh6_64_ctm.tar
wget "https://cloud.tsinghua.edu.cn/f/96204dbc2c074042acd1/?dl=1" \
    -O dm/dm8_20220927_x86_rh6_64_ent.zip
wget "https://cloud.tsinghua.edu.cn/f/c81a2c5fcb1641f5a7e7/?dl=1" \
    -O dm/DMInstall.bin
docker load < dm/dm8_20220822_rev166351_x86_rh6_64_ctm.tar
docker run --cpus=20 -m 60G -d --name dm --log-opt max-size=50m -p 5236:5236 dm8_single:v8.1.2.128_ent_x86_64_ctm_pack4

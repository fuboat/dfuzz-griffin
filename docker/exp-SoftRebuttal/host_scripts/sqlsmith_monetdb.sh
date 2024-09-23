#!/bin/bash

for ((i=0;i<14;++i))
do
    docker run --privileged -m 10G --cpus=3 -itd --name griffin_monetdb14 griffin_monetdb_rebuttal
done

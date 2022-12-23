#!/bin/bash

set -e

mkdir -p /dev/shm/out
ln -s /dev/shm/out /root/out
touch /root/out/split.db 
touch /root/out/sqlsim.db
ln -s /root/out/split.db /tmp
ln -s /root/out/sqlsim.db /tmp

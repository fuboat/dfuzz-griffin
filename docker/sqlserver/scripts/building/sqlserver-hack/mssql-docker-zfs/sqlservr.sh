#!/bin/bash

set -x
printf 'echo "/nodirect_open.so"    > /etc/ld.so.preload' | sudo -u root -i
printf 'echo "/afl-frida-trace.so"  >> /etc/ld.so.preload' | sudo -u root -i
export AFL_FRIDA_INST_NO_CACHE=1
# export AFL_FRIDA_INST_NO_OPTIMIZE=1
(sleep 3; printf 'echo "/nodirect_open.so"    > /etc/ld.so.preload' | sudo -u root -i) &
/opt/mssql/bin/sqlservr.bin "$@"
tail -f /dev/null

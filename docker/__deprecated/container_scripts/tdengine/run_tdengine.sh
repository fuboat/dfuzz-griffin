#!/bin/bash

kill -9 `pidof taosd`
rm -rf /var/lib/taos/*
(sleep 5 && rm /var/lib/taos/mnode/wal/00000000000000000000.log && ln -s /dev/null /var/lib/taos/mnode/wal/00000000000000000000.log) &
taosd
wait

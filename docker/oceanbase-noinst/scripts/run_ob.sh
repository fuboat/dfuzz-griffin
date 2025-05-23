#!/bin/bash

export ASAN_SYMBOLIZER_PATH=./tools/llvm-symbolizer
export DEPLOY_PATH=/root/oceanbase/tools/deploy
export DEP_PATH=/root/oceanbase/deps/3rd
export IS_CE=1
export LD_LIBRARY_PATH_ORIG=/root/oceanbase/deps/3rd/u01/obclient/lib:
export LD_LIBRARY_PATH=/tmp/obtest/observer1/lib:
export OBD_BIN=/root/oceanbase/deps/3rd/usr/bin/obd
export OBD_DEPLOY_BASE_DIR=/root/oceanbase/tools/deploy
export OBD_DEV_MODE=1
export OBD_FORCE_UPDATE_PLUGINS=1
export OBD_HOME=/root/oceanbase/tools/deploy
export OBD_ID=769eb3c4-0a3f-11f0-b8f2-0242ac110006
export OBD_INSTALL_PRE=/root/oceanbase/deps/3rd
export OBD_LOCK_MODE=0
export OBD_PORT_GEN=10000
export OLDPWD=/root/oceanbase/tools/deploy
export PATH=/root/oceanbase/deps/3rd/usr/bin/:/root/.vscode-server/bin/ddc367ed5c8936efe395cffeec279b04ffd7db78/bin/remote-cli:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/root/.vscode-server/data/User/globalStorage/github.copilot-chat/debugCommand

cd /tmp/obtest/observer1/
/tmp/obtest/observer1/bin/observer -N -r 127.0.0.1:10001:10000 -p 10000 -P 10001 -z zone1 -n single-2 -c 1742994486 -d /tmp/obtest/observer1/store -i lo -o __min_full_resource_pool_memory=1073741824,datafile_size=2G,datafile_next=2G,datafile_maxsize=8G,log_disk_size=15G,memory_limit=6G,system_memory=1G,cpu_count=8,cache_wash_threshold=1G,workers_per_cpu_quota=10,schema_history_expire_time=1d,net_thread_count=4,syslog_io_bandwidth_limit=10G
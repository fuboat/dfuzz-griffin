mkdir /dev/shm/data
ln -sf /dev/shm/data/ /usr/local/mysql/data
./build_fast_dir.sh
export AFL_PRELOAD=/root/bin_original/usr/local/mysql/lib/libmysqlclient.so LD_PRELOAD=/root/bin_original/usr/local/mysql/lib/libmysqlclient.so AFL_DISABLE_TRIM=1 AFL_NO_AFFINITY=1
export SQLSIM_DISABLE_STARTUP_RESTART=1 SQLSIM_CONN_PORT=1000 SQLSIM_CONN_IP=127.0.0.1 SQLSIM_USERNAME=root SQLSIM_KILL_SERVER="/root/sqlsim_client_kill_mysql.sh 1000" SQLSIM_RESTART_SERVER="/root/sqlsim_client_init_mysql.sh 1000"
export SQLSIM_TARGET_ENV="SQLSIM_DISABLE_STARTUP_RESTART='' SQLSIM_CONN_PORT='2000' SQLSIM_CONN_IP='127.0.0.1' SQLSIM_USERNAME='root' SQLSIM_KILL_SERVER='/root/sqlsim_client_kill_mysql.sh 2000' SQLSIM_RESTART_SERVER='/root/sqlsim_client_init_mysql.sh 2000 /usr/local/mysql/bin/mysqld'"
export SQLSIM_TIMEOUT_MS=1000
export SQLSIM_DISABLE_SELF_MUTATE=1 SQLSIM_LIMIT_MERGE=1 AFL_DISABLE_TRIM=1 AFL_CUSTOM_MUTATOR_ONLY=1 AFL_CUSTOM_MUTATOR_LIBRARY=/root/seqfuzz.so SQLSIM_WHOLE_TESTCASE=1
SQLSIM_CHECK_PORT=2000 /root/AFLplusplus/afl-fuzz -i /root/LEGO/input/mysql/ -o out/ttt -t 100000 -- /root/autodriver

export SQLSIM_TARGET_ENV="SQLSIM_DISABLE_STARTUP_RESTART='' SQLSIM_PORT='2006' SQLSIM_DBNAME='OMG' SQLSIM_CHECK_PORT='2006'"

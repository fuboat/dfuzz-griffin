cd /root/squirrel/SQLite/fuzz_root/
SQLSIM_TIMEOUT_MS=1000 SQLSIM_DISABLE_TIMEOUT=1 AFL_NO_AFFINITY=1 ../AFL/afl-fuzz -i input/ -o output -t 1000 -- /root/bin_afl_perf__/usr/local/bin/sqlite3
/root/jingzhou_workspace/dfuzz-griffin/docker/common/binaries/AFLplusplus_modified/afl-fuzz \
-i /mnt/jingzhou_workspace/sqlsim/input-set/duckdb/ \
-o /mnt/jingzhou_workspace/sqlserverHacker/fuzz_dir \
-t 100000 \
-- /root/jingzhou_workspace/dfuzz-griffin/docker/common/bld_griffin/autodriver_odbc_v5_aflpp sqlserver
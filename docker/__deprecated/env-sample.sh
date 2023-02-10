# sqlite example

apt -y install libsqliteodbc unixodbc unixodbc-dev
export SQLSIM_RESET_LEVEL1_STMTS=""
export SQLSIM_RESET_LEVEL1_STMT_DELIMITER=""
export SQLSIM_RESET_LEVEL2_CMD=""
export SQLSIM_RESET_LEVEL3_CMD=""
export SQLSIM_RESET_LEVEL1_TIMEOUT_MS="100"
export SQLSIM_RESET_LEVEL2_TIMEOUT_MS="100"
export SQLSIM_RESET_LEVEL3_TIMEOUT_MS="100"
export SQLSIM_ODBC_CONN_CMD="Driver=/usr/lib/x86_64-linux-gnu/odbc/libsqlite3odbc.so;Database=:memory:"
export SQLSIM_KILL_SERVER=""
export SQLSIM_METADATA_QUERY_STMT="SELECT '' as fuck, type, name FROM sqlite_master"

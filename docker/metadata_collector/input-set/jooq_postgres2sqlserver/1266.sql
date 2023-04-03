select pid from pg_stat_activity where query = 'SELECT wait_pid(pg_backend_pid())';

select count(*) from INFORMATION_SCHEMA.PROCESSLIST where (STATE = [User lock] and INFO = [update t1 set n = get_lock('mysqltest_lock', 100)]);

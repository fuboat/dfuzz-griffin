select case when @@binlog_format = 'STATEMENT' then 1 when not (@@binlog_format = 'STATEMENT') then 0 end;
select case when (@@global.log_bin = 1 and @@global.binlog_format = 'ROW') then 1 when not (@@global.log_bin = 1 and @@global.binlog_format = 'ROW') then 0 end;
select @@datadir;
select @@innodb_lock_wait_timeout;
select case when (@@global.log_bin = 1 and @@global.binlog_format = 'ROW') then 1 when not (@@global.log_bin = 1 and @@global.binlog_format = 'ROW') then 0 end;

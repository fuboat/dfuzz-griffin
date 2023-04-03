select case when @@binlog_format like 'STATEMENT' then 1 when not (@@binlog_format like 'STATEMENT') then 0 end;
select db_name();
select @@GLOBAL.log_error;

select count(*) from information_schema.engines where ((support = 'YES' or support = 'DEFAULT') and engine = 'blackhole');
select case when @@binlog_format like 'STATEMENT' then 1 when not (@@binlog_format like 'STATEMENT') then 0 end;

select case when @@binlog_format like 'ROW' then 1 when not (@@binlog_format like 'ROW') then 0 end;
select @@binlog_cache_size Value;
select @@max_binlog_cache_size Value;

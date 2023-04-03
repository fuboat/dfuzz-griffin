select case when @@binlog_format like 'MIXED' then 1 when not (@@binlog_format like 'MIXED') then 0 end;
select @@SERVER_UUID;

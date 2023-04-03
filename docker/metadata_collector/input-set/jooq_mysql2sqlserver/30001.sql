select case when @@binlog_format = 'STATEMENT' then 1 when not (@@binlog_format = 'STATEMENT') then 0 end;

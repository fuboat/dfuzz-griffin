select case when @@binlog_format = 'ROW' then 1 when not (@@binlog_format = 'ROW') then 0 end;

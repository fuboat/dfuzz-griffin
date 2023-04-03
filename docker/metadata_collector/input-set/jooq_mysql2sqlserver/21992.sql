select case when 0 = 1 then 1 when not (0 = 1) then 0 end;
select case when (@@binlog_format like 'MIXED' or @@binlog_format like 'STATEMENT') then 1 when not (@@binlog_format like 'MIXED' or @@binlog_format like 'STATEMENT') then 0 end;

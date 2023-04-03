select case when @@binlog_format = 'STATEMENT' then 1 when not (@@binlog_format = 'STATEMENT') then 0 end;
select case when @@binlog_format <> 'STATEMENT' then 1 when not (@@binlog_format <> 'STATEMENT') then 0 end;
select case when @@binlog_format = 'STATEMENT' then 1 when not (@@binlog_format = 'STATEMENT') then 0 end;
select case when @@binlog_format <> 'STATEMENT' then 1 when not (@@binlog_format <> 'STATEMENT') then 0 end;
select case when 0 = 0 then 1 when not (0 = 0) then 0 end;
select case when 0 > 0 then 1 when not (0 > 0) then 0 end;
select case when 0 = 0 then 1 when not (0 = 0) then 0 end;
select case when 0 > 0 then 1 when not (0 > 0) then 0 end;

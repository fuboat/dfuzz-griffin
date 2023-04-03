select case when @@binlog_format like 'STATEMENT' then 1 when not (@@binlog_format like 'STATEMENT') then 0 end;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where id = '123';

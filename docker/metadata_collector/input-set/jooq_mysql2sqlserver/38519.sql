select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where (info like 'rename%' and state = 'Waiting for table metadata lock');
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where (info like 'select%' and state = 'User lock');

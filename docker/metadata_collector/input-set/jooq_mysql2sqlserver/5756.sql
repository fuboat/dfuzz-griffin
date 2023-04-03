select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from information_schema.processlist where state like 'Waiting for table metadata lock';
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from information_schema.processlist where state like 'Waiting for table metadata lock';

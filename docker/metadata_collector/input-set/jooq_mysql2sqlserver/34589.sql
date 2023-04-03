select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where (state = [Waiting for table level lock] and info like [INSERT INTO t1%]);

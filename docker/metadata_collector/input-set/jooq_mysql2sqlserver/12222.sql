select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = 'Waiting for table metadata lock' and info = 'drop table t1');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = 'Waiting for table metadata lock' and info = 'drop table t1');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = 'Waiting for table metadata lock' and info = 'drop table t1');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = 'Waiting for table metadata lock' and info = 'drop table t3');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = 'Waiting for table metadata lock' and info = 'drop table t2');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [lock tables t1 write]);

select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = 'Waiting for table metadata lock' and info = 'rename table t0 to t3, t1 to t0, t3 to t1');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = 'Waiting for table metadata lock' and info = 'drop table t2');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [handler t1 read a next]);

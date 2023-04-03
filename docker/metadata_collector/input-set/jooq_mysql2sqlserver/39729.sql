select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where state = [Waiting for table flush];
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [rename table t1 to t0]);

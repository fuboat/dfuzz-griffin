select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table level lock] and info = [update low_priority t1 set n = 4]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table level lock] and info = [update low_priority t1 set n = 4]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [alter table t1 auto_increment=0]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table level lock] and info = [update t1 set i= 10]);

select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [INSERT INTO t1 VALUES (2, 2)]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [FLUSH TABLE t1 FOR EXPORT]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [DROP TABLE t1]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [FLUSH LOCAL TABLES t1 FOR EXPORT]);

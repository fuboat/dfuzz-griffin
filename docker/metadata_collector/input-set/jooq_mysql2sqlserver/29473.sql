select @@datadir;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (INFO like 'ALTER TABLE t1%REORGANIZE PARTITION hour_003, hour_004%' and STATE = 'Waiting for table metadata lock');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (INFO like 'ALTER TABLE t1%REORGANIZE PARTITION hour_003, hour_004%' and STATE = 'Waiting for table metadata lock');
select @@datadir;

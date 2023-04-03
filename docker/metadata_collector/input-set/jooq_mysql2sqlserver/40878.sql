select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [ALTER TABLE t1 DISABLE KEYS]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [ALTER TABLE t1 DISCARD TABLESPACE]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [ALTER TABLE t1 IMPORT TABLESPACE]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [ALTER TABLE t1 DISCARD TABLESPACE]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [ALTER TABLE t1 IMPORT TABLESPACE]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [ALTER TABLE t1 IMPORT TABLESPACE]);
select (cast(@@datadir as varchar(max)) + 'test/');
select (cast(@@datadir as varchar(max)) + 'test/');

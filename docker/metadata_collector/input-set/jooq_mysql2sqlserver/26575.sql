select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [alter table t1 add column c4 int]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table metadata lock] and info = [alter table t1 add column c4 int]);
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;

select case when count(*) >= 1 then 1 when not (count(*) >= 1) then 0 end from performance_schema.data_locks where (OBJECT_NAME = 't1_x_gap' and LOCK_STATUS = 'WAITING');
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from performance_schema.data_locks where (OBJECT_NAME = 't1_x_gap' and LOCK_STATUS = 'WAITING');
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;

select case when count(*) >= 1 then 1 when not (count(*) >= 1) then 0 end from performance_schema.data_locks where (OBJECT_NAME = 't1_s_gap' and LOCK_STATUS = 'WAITING');

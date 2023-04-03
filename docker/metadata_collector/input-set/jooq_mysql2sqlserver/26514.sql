select case when count(*) >= 1 then 1 when not (count(*) >= 1) then 0 end from performance_schema.data_locks where (OBJECT_NAME = 'explain_test_table' and LOCK_STATUS = 'WAITING');
select case when count(*) >= 1 then 1 when not (count(*) >= 1) then 0 end from performance_schema.data_locks where (OBJECT_NAME = 'noise_table' and LOCK_STATUS = 'WAITING');

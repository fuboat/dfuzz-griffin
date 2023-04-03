select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.data_locks where (object_name = [t1_is] and lock_type = [RECORD] and lock_mode = [X,REC_NOT_GAP] and lock_status = [WAITING]);
select case when @health_check <> 4 then 1 when not (@health_check <> 4) then 0 end;

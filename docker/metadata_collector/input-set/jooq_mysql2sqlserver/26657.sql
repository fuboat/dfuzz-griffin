select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where (state = [Waiting for backup lock] and id = 164);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where (state = [Waiting for backup lock] and id = 167);

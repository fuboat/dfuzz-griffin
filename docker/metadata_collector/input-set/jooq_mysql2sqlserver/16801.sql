select count(*) from performance_schema.global_variables where (VARIABLE_NAME = 'THREAD_HANDLING' and VARIABLE_VALUE = 'loaded-dynamically');
select case when count(*) = 6 then 1 when not (count(*) = 6) then 0 end from INFORMATION_SCHEMA.PROCESSLIST;
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from INFORMATION_SCHEMA.PROCESSLIST;
select case when count(*) = 4 then 1 when not (count(*) = 4) then 0 end from INFORMATION_SCHEMA.PROCESSLIST;
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from INFORMATION_SCHEMA.PROCESSLIST;

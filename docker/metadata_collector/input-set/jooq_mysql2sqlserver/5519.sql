select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.session_status where (VARIABLE_NAME = 'Threads_cached' and VARIABLE_VALUE = 5);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.session_status where (VARIABLE_NAME = 'Threads_cached' and VARIABLE_VALUE = 2);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.session_status where (VARIABLE_NAME = 'Threads_cached' and VARIABLE_VALUE = 0);

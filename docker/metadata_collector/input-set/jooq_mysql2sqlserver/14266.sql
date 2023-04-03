select count(*) from performance_schema.global_variables where (VARIABLE_NAME = 'THREAD_HANDLING' and VARIABLE_VALUE = 'loaded-dynamically');
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;

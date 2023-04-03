select count(*) from performance_schema.global_variables where (VARIABLE_NAME = 'THREAD_HANDLING' and VARIABLE_VALUE = 'loaded-dynamically');
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select count(USER) from INFORMATION_SCHEMA.PROCESSLIST where USER <> 'event_scheduler';
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;

select count(*) from performance_schema.global_variables where (VARIABLE_NAME = 'THREAD_HANDLING' and VARIABLE_VALUE = 'loaded-dynamically');
select count(USER) from INFORMATION_SCHEMA.PROCESSLIST where USER <> 'event_scheduler';
select case when 4 <= (3 + 1) then 1 when not (4 <= (3 + 1)) then 0 end;
select case when 4 <= (3 + 1) then 1 when not (4 <= (3 + 1)) then 0 end;
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;

select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.plugins where plugin_name like 'test_sql_processlist';
select @@datadir;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.plugins where plugin_name like 'test_sql_processlist';

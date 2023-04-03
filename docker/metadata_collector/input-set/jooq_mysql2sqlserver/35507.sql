select case when substring(variable_value, 1, 33) = 'Buffer pool(s) dump completed at ' then 1 when not (substring(variable_value, 1, 33) = 'Buffer pool(s) dump completed at ') then 0 end from performance_schema.global_status where lower(variable_name) = 'innodb_buffer_pool_dump_status';
select (cast(@@datadir as varchar(max)) + cast(@@global.innodb_buffer_pool_filename as varchar(max)));
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select (900 * 10);
select case when substring(variable_value, 1, 33) = 'Buffer pool(s) load completed at ' then 1 when not (substring(variable_value, 1, 33) = 'Buffer pool(s) load completed at ') then 0 end from performance_schema.global_status where lower(variable_name) = 'innodb_buffer_pool_load_status';

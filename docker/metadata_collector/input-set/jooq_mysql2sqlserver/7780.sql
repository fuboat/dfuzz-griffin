select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from performance_schema.global_status where (lower(variable_name) = 'innodb_page_size' and variable_value <= 16384);
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');

select password_last_changed from mysql.user where (Host = 'localhost' and User = 'mysql.sys');
select Timestamp from mysql.tables_priv where (Host = 'localhost' and Db = 'sys' and User = 'mysql.sys' and Table_name = 'sys_config');
select @default_plugin;
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');

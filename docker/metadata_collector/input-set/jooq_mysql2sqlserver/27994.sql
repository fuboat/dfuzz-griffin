select case when @@GLOBAL.innodb_checksum_algorithm like 'strict_%' then 1 when not (@@GLOBAL.innodb_checksum_algorithm like 'strict_%') then 0 end;
select @@GLOBAL.innodb_checksum_algorithm;
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');

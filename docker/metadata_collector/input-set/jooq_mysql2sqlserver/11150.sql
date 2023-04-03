select case when count(plugin_status) = 0 then 1 when not (count(plugin_status) = 0) then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select case when plugin_status <> 'ACTIVE' then 1 when not (plugin_status <> 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select iif(@@license = 'Commercial', 'PROPRIETARY', @@license);
select plugin_license from information_schema.plugins where plugin_name = 'mysqlx';

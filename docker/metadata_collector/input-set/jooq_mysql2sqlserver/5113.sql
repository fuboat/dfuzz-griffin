select @@session.myisam_sort_buffer_size;
select case when @@session.myisam_sort_buffer_size > 4294967295 then 1 when not (@@session.myisam_sort_buffer_size > 4294967295) then 0 end;
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');

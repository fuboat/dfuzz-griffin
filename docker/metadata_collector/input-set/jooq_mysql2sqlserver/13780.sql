select case when count(plugin_status) = 0 then 1 when not (count(plugin_status) = 0) then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select case when plugin_status <> 'ACTIVE' then 1 when not (plugin_status <> 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when variable_value = 1 then 1 when not (variable_value = 1) then 0 end from performance_schema.global_status where variable_name like 'Mysqlx_sessions_fatal_error';
select case when len([0]) = 0 then 1 when not (len([0]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions'], (len(['Mysqlx_sessions']) + 2), 2147483647));
select trim(substring([0], (len([0]) + 2), 2147483647));
select case when VARIABLE_VALUE = 0 then 1 when not (VARIABLE_VALUE = 0) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions';
select case when closed = accepted then 1 when not (closed = accepted) then 0 end from (select VARIABLE_VALUE closed from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_closed]) t1, (select VARIABLE_VALUE accepted from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_accepted]) t2;

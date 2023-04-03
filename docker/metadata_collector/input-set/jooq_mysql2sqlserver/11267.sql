select case when count(plugin_status) = 0 then 1 when not (count(plugin_status) = 0) then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select case when plugin_status <> 'ACTIVE' then 1 when not (plugin_status <> 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([1, 1]) = 0 then 1 when not (len([1, 1]) = 0) then 0 end;
select trim(substring(['Mysqlx_connections_closed',
'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([1, 1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select trim(substring([
'Mysqlx_sessions_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select case when len([0, 3]) = 0 then 1 when not (len([0, 3]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions']) + 2), 2147483647));
select trim(substring([0, 3], (len([0]) + 2), 2147483647));
select case when VARIABLE_VALUE = 0 then 1 when not (VARIABLE_VALUE = 0) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([3], (len([3]) + 2), 2147483647));
select case when VARIABLE_VALUE = 3 then 1 when not (VARIABLE_VALUE = 3) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([0, 4]) = 0 then 1 when not (len([0, 4]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions']) + 2), 2147483647));
select trim(substring([0, 4], (len([0]) + 2), 2147483647));
select case when VARIABLE_VALUE = 0 then 1 when not (VARIABLE_VALUE = 0) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([4], (len([4]) + 2), 2147483647));
select case when VARIABLE_VALUE = 4 then 1 when not (VARIABLE_VALUE = 4) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([0]) = 0 then 1 when not (len([0]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions'], (len(['Mysqlx_sessions']) + 2), 2147483647));
select trim(substring([0], (len([0]) + 2), 2147483647));
select case when VARIABLE_VALUE = 0 then 1 when not (VARIABLE_VALUE = 0) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions';
select case when closed = accepted then 1 when not (closed = accepted) then 0 end from (select VARIABLE_VALUE closed from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_closed]) t1, (select VARIABLE_VALUE accepted from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_accepted]) t2;
select case when len([2, 4]) = 0 then 1 when not (len([2, 4]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_rejected',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_rejected']) + 2), 2147483647));
select trim(substring([2, 4], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_rejected';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([4], (len([4]) + 2), 2147483647));
select case when VARIABLE_VALUE = 4 then 1 when not (VARIABLE_VALUE = 4) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([1,1]) = 0 then 1 when not (len([1,1]) = 0) then 0 end;
select trim(substring(['Mysqlx_connections_closed',
'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([1,1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select trim(substring([
'Mysqlx_sessions_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select case when len([1, 2]) = 0 then 1 when not (len([1, 2]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_rejected',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_rejected']) + 2), 2147483647));
select trim(substring([1, 2], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_rejected';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([2], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([2, 3]) = 0 then 1 when not (len([2, 3]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_rejected',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_rejected']) + 2), 2147483647));
select trim(substring([2, 3], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_rejected';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([3], (len([3]) + 2), 2147483647));
select case when VARIABLE_VALUE = 3 then 1 when not (VARIABLE_VALUE = 3) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([3, 4]) = 0 then 1 when not (len([3, 4]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_rejected',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_rejected']) + 2), 2147483647));
select trim(substring([3, 4], (len([3]) + 2), 2147483647));
select case when VARIABLE_VALUE = 3 then 1 when not (VARIABLE_VALUE = 3) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_rejected';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([4], (len([4]) + 2), 2147483647));
select case when VARIABLE_VALUE = 4 then 1 when not (VARIABLE_VALUE = 4) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([4, 5]) = 0 then 1 when not (len([4, 5]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_rejected',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_rejected']) + 2), 2147483647));
select trim(substring([4, 5], (len([4]) + 2), 2147483647));
select case when VARIABLE_VALUE = 4 then 1 when not (VARIABLE_VALUE = 4) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_rejected';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([5], (len([5]) + 2), 2147483647));
select case when VARIABLE_VALUE = 5 then 1 when not (VARIABLE_VALUE = 5) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([5, 6]) = 0 then 1 when not (len([5, 6]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_rejected',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_rejected']) + 2), 2147483647));
select trim(substring([5, 6], (len([5]) + 2), 2147483647));
select case when VARIABLE_VALUE = 5 then 1 when not (VARIABLE_VALUE = 5) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_rejected';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([6], (len([6]) + 2), 2147483647));
select case when VARIABLE_VALUE = 6 then 1 when not (VARIABLE_VALUE = 6) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([2, 7]) = 0 then 1 when not (len([2, 7]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_closed',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([2, 7], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([7], (len([7]) + 2), 2147483647));
select case when VARIABLE_VALUE = 7 then 1 when not (VARIABLE_VALUE = 7) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([3, 8]) = 0 then 1 when not (len([3, 8]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_closed',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([3, 8], (len([3]) + 2), 2147483647));
select case when VARIABLE_VALUE = 3 then 1 when not (VARIABLE_VALUE = 3) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([8], (len([8]) + 2), 2147483647));
select case when VARIABLE_VALUE = 8 then 1 when not (VARIABLE_VALUE = 8) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([1, 1]) = 0 then 1 when not (len([1, 1]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_closed',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([1, 1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([2, 2]) = 0 then 1 when not (len([2, 2]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_closed',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([2, 2], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([2], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([1, 1]) = 0 then 1 when not (len([1, 1]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_closed',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([1, 1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([2, 2]) = 0 then 1 when not (len([2, 2]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_closed',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([2, 2], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([2], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([1, 1]) = 0 then 1 when not (len([1, 1]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_rejected',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_rejected']) + 2), 2147483647));
select trim(substring([1, 1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_rejected';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select case when len([1, 2]) = 0 then 1 when not (len([1, 2]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_closed',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([1, 2], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([2], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([1, 1]) = 0 then 1 when not (len([1, 1]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_closed',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([1, 1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([1, 1]) = 0 then 1 when not (len([1, 1]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions_closed',
'Mysqlx_connections_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([1, 1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select trim(substring([
'Mysqlx_connections_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([1], (len([1]) + 2), 2147483647));
select case when VARIABLE_VALUE = 1 then 1 when not (VARIABLE_VALUE = 1) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([2, 2, 2]) = 0 then 1 when not (len([2, 2, 2]) = 0) then 0 end;
select trim(substring(['Mysqlx_connections_closed', 'Mysqlx_connections_accepted', 'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([2, 2, 2], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select trim(substring(['Mysqlx_connections_accepted', 'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_accepted']) + 2), 2147483647));
select trim(substring([2, 2], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_accepted';
select trim(substring(['Mysqlx_sessions_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([2], (len([2]) + 2), 2147483647));
select case when VARIABLE_VALUE = 2 then 1 when not (VARIABLE_VALUE = 2) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([3, 3, 3]) = 0 then 1 when not (len([3, 3, 3]) = 0) then 0 end;
select trim(substring(['Mysqlx_connections_closed', 'Mysqlx_connections_accepted', 'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([3, 3, 3], (len([3]) + 2), 2147483647));
select case when VARIABLE_VALUE = 3 then 1 when not (VARIABLE_VALUE = 3) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select trim(substring(['Mysqlx_connections_accepted', 'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_accepted']) + 2), 2147483647));
select trim(substring([3, 3], (len([3]) + 2), 2147483647));
select case when VARIABLE_VALUE = 3 then 1 when not (VARIABLE_VALUE = 3) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_accepted';
select trim(substring(['Mysqlx_sessions_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([3], (len([3]) + 2), 2147483647));
select case when VARIABLE_VALUE = 3 then 1 when not (VARIABLE_VALUE = 3) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select case when len([6, 6, 6]) = 0 then 1 when not (len([6, 6, 6]) = 0) then 0 end;
select trim(substring(['Mysqlx_connections_closed', 'Mysqlx_connections_accepted', 'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([6, 6, 6], (len([6]) + 2), 2147483647));
select case when VARIABLE_VALUE = 6 then 1 when not (VARIABLE_VALUE = 6) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select trim(substring(['Mysqlx_connections_accepted', 'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_accepted']) + 2), 2147483647));
select trim(substring([6, 6], (len([6]) + 2), 2147483647));
select case when VARIABLE_VALUE = 6 then 1 when not (VARIABLE_VALUE = 6) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_accepted';
select trim(substring(['Mysqlx_sessions_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([6], (len([6]) + 2), 2147483647));
select case when VARIABLE_VALUE = 6 then 1 when not (VARIABLE_VALUE = 6) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select case when len([10, 10, 10]) = 0 then 1 when not (len([10, 10, 10]) = 0) then 0 end;
select trim(substring(['Mysqlx_connections_closed', 'Mysqlx_connections_accepted', 'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_closed']) + 2), 2147483647));
select trim(substring([10, 10, 10], (len([10]) + 2), 2147483647));
select case when VARIABLE_VALUE = 10 then 1 when not (VARIABLE_VALUE = 10) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_closed';
select trim(substring(['Mysqlx_connections_accepted', 'Mysqlx_sessions_closed'], (len(['Mysqlx_connections_accepted']) + 2), 2147483647));
select trim(substring([10, 10], (len([10]) + 2), 2147483647));
select case when VARIABLE_VALUE = 10 then 1 when not (VARIABLE_VALUE = 10) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_connections_accepted';
select trim(substring(['Mysqlx_sessions_closed'], (len(['Mysqlx_sessions_closed']) + 2), 2147483647));
select trim(substring([10], (len([10]) + 2), 2147483647));
select case when VARIABLE_VALUE = 10 then 1 when not (VARIABLE_VALUE = 10) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions_closed';
select case when len([0]) = 0 then 1 when not (len([0]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions'], (len(['Mysqlx_sessions']) + 2), 2147483647));
select trim(substring([0], (len([0]) + 2), 2147483647));
select case when VARIABLE_VALUE = 0 then 1 when not (VARIABLE_VALUE = 0) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions';
select case when closed = accepted then 1 when not (closed = accepted) then 0 end from (select VARIABLE_VALUE closed from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_closed]) t1, (select VARIABLE_VALUE accepted from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_accepted]) t2;
select case when len([0]) = 0 then 1 when not (len([0]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions'], (len(['Mysqlx_sessions']) + 2), 2147483647));
select trim(substring([0], (len([0]) + 2), 2147483647));
select case when VARIABLE_VALUE = 0 then 1 when not (VARIABLE_VALUE = 0) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions';
select case when closed = accepted then 1 when not (closed = accepted) then 0 end from (select VARIABLE_VALUE closed from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_closed]) t1, (select VARIABLE_VALUE accepted from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_accepted]) t2;
select @@server_id;
select case when plugin_status = 'ACTIVE' then 1 when not (plugin_status = 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when len([0]) = 0 then 1 when not (len([0]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions'], (len(['Mysqlx_sessions']) + 2), 2147483647));
select trim(substring([0], (len([0]) + 2), 2147483647));
select case when VARIABLE_VALUE = 0 then 1 when not (VARIABLE_VALUE = 0) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions';
select case when closed = accepted then 1 when not (closed = accepted) then 0 end from (select VARIABLE_VALUE closed from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_closed]) t1, (select VARIABLE_VALUE accepted from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_accepted]) t2;

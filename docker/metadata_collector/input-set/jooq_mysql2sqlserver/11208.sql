select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.SCHEMATA where SCHEMA_NAME like 'db_x';
select (5 * 10);
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where user = 'event_scheduler';
select case when @@global.event_scheduler <> 'ON' then 1 when not (@@global.event_scheduler <> 'ON') then 0 end;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (user = 'event_scheduler' and command = 'Daemon');
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.events where (event_name = 'e_43' and interval_value = 5);
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.events where (event_name = 'e_43' and interval_value = 5);
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where (db = 'events_test' and command = 'Connect' and user = current_user);

select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.events_statements_history_long where object_type = 'EVENT';
select (5 * 10);
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where user = 'event_scheduler';
select case when @@global.event_scheduler <> 'ON' then 1 when not (@@global.event_scheduler <> 'ON') then 0 end;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (user = 'event_scheduler' and command = 'Daemon');
select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;

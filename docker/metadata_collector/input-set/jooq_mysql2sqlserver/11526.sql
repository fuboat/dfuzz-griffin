select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));
select case when @@global.event_scheduler <> 'ON' then 1 when not (@@global.event_scheduler <> 'ON') then 0 end;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (user = 'event_scheduler' and command = 'Daemon');
select (20 * 10);

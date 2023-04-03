select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.events where (event_name = 'event_2' and status = 'DISABLED');
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.events where event_name = 'event_3';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.events where (event_name = 'event_4' and status = 'DISABLED');
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where (db = 'events_test' and command = 'Connect' and user = current_user);

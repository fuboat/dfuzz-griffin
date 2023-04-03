select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where (db = 'events_test' and command = 'Connect' and user = current_user);
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where (db = 'events_test' and command = 'Connect' and user = current_user);

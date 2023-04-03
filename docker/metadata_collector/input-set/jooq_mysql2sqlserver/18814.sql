select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.events where event_name = 'event_status';
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.events where event_name = 'event_status';
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;

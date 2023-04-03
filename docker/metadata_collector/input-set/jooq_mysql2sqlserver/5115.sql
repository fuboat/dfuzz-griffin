select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from information_schema.processlist;
select case when count(*) <= 3 then 1 when not (count(*) <= 3) then 0 end from performance_schema.threads where [TYPE] = 'FOREGROUND';
select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;

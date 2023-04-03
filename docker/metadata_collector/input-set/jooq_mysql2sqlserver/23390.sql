select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for global read lock] and info = [DROP FUNCTION metaphon]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where state = [Waiting for global read lock];

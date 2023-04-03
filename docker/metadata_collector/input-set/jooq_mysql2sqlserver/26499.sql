select case when count(id) <= 2 then 1 when not (count(id) <= 2) then 0 end from information_schema.processlist where user = 'root';

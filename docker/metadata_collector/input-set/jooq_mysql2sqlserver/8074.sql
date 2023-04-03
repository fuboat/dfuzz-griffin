select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = 'executing' and info = 'SELECT * FROM t1 FOR UPDATE');

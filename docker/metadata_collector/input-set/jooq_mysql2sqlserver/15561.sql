select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = 'User lock' and info = 'SELECT get_lock("test", 100000)');

select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for table level lock] and info = [INSERT INTO t2 VALUES (3)]);

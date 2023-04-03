select @@datadir;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state like [Waiting%] and info = [ALTER TABLE t2 ADD val INT]);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state like [Waiting%] and info = [ALTER TABLE t2 ADD val INT]);
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;

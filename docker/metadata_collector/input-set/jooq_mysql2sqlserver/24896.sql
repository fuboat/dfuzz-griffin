select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.processlist where (state = [Waiting for schema metadata lock] and info = [DROP DATABASE bug19573998]);
select @@datadir;

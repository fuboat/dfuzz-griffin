select @@datadir;
select @@datadir;
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where info like 'PLUGIN%';
select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from information_schema.processlist where info like 'PLUGIN%';

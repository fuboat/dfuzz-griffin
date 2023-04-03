select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.processlist where id = '32';
select @@global.max_connections;

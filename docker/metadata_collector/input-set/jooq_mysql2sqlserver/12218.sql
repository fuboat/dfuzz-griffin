select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.tables where table_name = [t1];
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from information_schema.tables where table_name = [t1];

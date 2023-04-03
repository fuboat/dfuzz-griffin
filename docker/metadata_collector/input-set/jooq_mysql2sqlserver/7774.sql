select case when (support = 'YES' or support = 'DEFAULT') then 1 when not (support = 'YES' or support = 'DEFAULT') then 0 end from information_schema.engines where engine = 'archive';
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));

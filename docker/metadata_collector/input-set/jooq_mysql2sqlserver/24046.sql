select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));
select case when @@binlog_format like 'STATEMENT' then 1 when not (@@binlog_format like 'STATEMENT') then 0 end;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));

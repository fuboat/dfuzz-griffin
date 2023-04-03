select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.ENGINES where (engine = 'myisam' and support in ('YES', 'DEFAULT', 'ENABLED'));
select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;
select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;
select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;
select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;
select @@global.default_storage_engine;
select @@global.default_storage_engine;

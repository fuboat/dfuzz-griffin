select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from performance_schema.global_status where (lower(variable_name) = 'innodb_page_size' and variable_value <= 16384);
select @@datadir;
select @@default_storage_engine;
select count(*) from information_schema.engines where (support in ('YES', 'DEFAULT') and engine = 'PERFORMANCE_SCHEMA');

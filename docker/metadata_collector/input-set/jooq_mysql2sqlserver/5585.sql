select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from performance_schema.global_status where (lower(variable_name) = 'innodb_page_size' and variable_value <= 16384);
select @@innodb_buffer_pool_size;
select round((10485760 * 2.0), 0);
select round((20971520 / 1024), 0);

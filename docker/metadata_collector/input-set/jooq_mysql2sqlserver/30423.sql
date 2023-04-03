select case when substring(variable_value, 1, 33) = 'Buffer pool(s) dump completed at ' then 1 when not (substring(variable_value, 1, 33) = 'Buffer pool(s) dump completed at ') then 0 end from performance_schema.global_status where lower(variable_name) = 'innodb_buffer_pool_dump_status';
select (cast(@@datadir as varchar(max)) + cast(@@global.innodb_buffer_pool_filename as varchar(max)));

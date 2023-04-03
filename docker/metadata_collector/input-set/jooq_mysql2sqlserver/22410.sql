select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from performance_schema.global_status where (lower(variable_name) = 'innodb_page_size' and variable_value <= 16384);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.global_status where (lower(variable_name) = 'innodb_page_size' and variable_value = 4096);
select @@innodb_file_per_table;
select @@innodb_ft_aux_table;

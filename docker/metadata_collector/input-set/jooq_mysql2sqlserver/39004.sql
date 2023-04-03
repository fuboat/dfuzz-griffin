select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from performance_schema.global_status where (lower(variable_name) = 'innodb_page_size' and variable_value <= 16384);
select round((@@innodb_page_size / 16), 0, 1);
select round(((3 * @@innodb_page_size) / 16), 0, 1);

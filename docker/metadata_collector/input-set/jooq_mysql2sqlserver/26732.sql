select case when @@binlog_format = 'STATEMENT' then 1 when not (@@binlog_format = 'STATEMENT') then 0 end;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from performance_schema.global_status where (lower(variable_name) = 'innodb_page_size' and variable_value >= 8192);

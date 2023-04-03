select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from performance_schema.global_status where (lower(variable_name) = 'innodb_page_size' and variable_value <= 16384);
select n_rows from mysql.innodb_table_stats where table_name = 'bug18384390';
select table_rows from information_schema.tables where table_name = 'bug18384390';
select stat_value from mysql.innodb_index_stats where (table_name = 'bug18384390' and stat_name = 'n_diff_pfx01');
select cardinality from information_schema.statistics where table_name = 'bug18384390';
select round(((1024 * 30) / 100), 0);
select (1024 - 307);
select (1024 + 307);

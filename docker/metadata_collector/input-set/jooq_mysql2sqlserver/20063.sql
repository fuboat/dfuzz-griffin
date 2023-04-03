select case when stat_value = 2 then 1 when not (stat_value = 2) then 0 end from mysql.innodb_index_stats where (table_name = 'arddl' and index_name = 'PRIMARY' and stat_name = 'n_diff_pfx01');
select case when stat_value = 2 then 1 when not (stat_value = 2) then 0 end from mysql.innodb_index_stats where (table_name = 'arddl' and index_name = 'PRIMARY' and stat_name = 'n_diff_pfx01');

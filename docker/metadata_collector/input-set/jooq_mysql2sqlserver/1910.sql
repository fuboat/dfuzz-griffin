select table_name, index_name, stat_name, stat_value from mysql.innodb_index_stats where table_name in ('stats_rename_old', 'stats_rename_new');
create table stats_rename_old (a int not null, primary key (a)) engine INNODB stats_persistent 1;
select table_name, index_name, stat_name, stat_value from mysql.innodb_index_stats where table_name in ('stats_rename_old', 'stats_rename_new');
exec sp_rename stats_rename_old, stats_rename_new;
select table_name, index_name, stat_name, stat_value from mysql.innodb_index_stats where table_name in ('stats_rename_old', 'stats_rename_new');
drop table stats_rename_new;

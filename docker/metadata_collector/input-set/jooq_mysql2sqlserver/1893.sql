create table test_ps_create_on_corrupted (a int not null, primary key (a)) engine INNODB stats_persistent 1;
select table_rows, avg_row_length, max_data_length, index_length from information_schema.tables where table_name = 'test_ps_create_on_corrupted';
create table t (a int) engine InnoDB stats_persistent 1;
alter table mysql.innodb_index_stats alter column stat_description varchar(1024) collate utf8mb3_bin not null;
drop table t;
select table_rows, avg_row_length, max_data_length, index_length from information_schema.tables where table_name = 'test_ps_create_on_corrupted';
drop table test_ps_create_on_corrupted;

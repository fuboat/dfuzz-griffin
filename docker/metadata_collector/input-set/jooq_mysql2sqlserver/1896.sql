create table test_ps_fetch_corrupted (a int not null, primary key (a)) engine INNODB stats_persistent 1;
select table_rows, avg_row_length, max_data_length, index_length from information_schema.tables where table_name = 'test_ps_fetch_corrupted';
select seq_in_index, column_name, cardinality from information_schema.statistics where table_name = 'test_ps_fetch_corrupted' order by index_name, seq_in_index;
select table_rows, avg_row_length, max_data_length, index_length from information_schema.tables where table_name = 'test_ps_fetch_corrupted';
drop table test_ps_fetch_corrupted;

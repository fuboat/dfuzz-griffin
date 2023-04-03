create table test_ps_fetch_nonexistent (a int not null, primary key (a)) engine INNODB stats_persistent 1;
delete from mysql.innodb_table_stats where table_name = 'test_ps_fetch_nonexistent';
select table_rows, avg_row_length, max_data_length, index_length from information_schema.tables where table_name = 'test_ps_fetch_nonexistent';
drop table test_ps_fetch_nonexistent;

select @start_value;
select @@global.innodb_table_locks;
select @@session.innodb_table_locks;
commit;
select @@global.innodb_table_locks;

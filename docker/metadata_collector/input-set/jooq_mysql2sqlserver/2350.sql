create database mysqltest1;
select database_name, table_name, len(table_name) from mysql.innodb_table_stats where database_name = 'mysqltest1';
select database_name, table_name, len(table_name) from mysql.innodb_table_stats where database_name = 'mysqltest1';
insert into mysqltest1.t1 values (1);
drop database mysqltest1;

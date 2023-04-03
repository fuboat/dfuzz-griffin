create table mysql.random_test_table (id int);
insert into mysql.random_test_table values (1);
drop table mysql.random_test_table;
delete from mysql.user where user like 'r\_%';

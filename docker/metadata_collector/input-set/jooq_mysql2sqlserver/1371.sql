create database mysqltest1;
create table mysqltest1.t1 (a int);
insert into mysqltest1.t1 values (1), (2), (3);
select * from mysqltest1.t1;
select * from mysqltest1.t1;
drop database mysqltest1;

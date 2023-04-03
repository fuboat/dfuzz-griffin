create database B37656;
create database BUG37656;
use B37656;
create table T1 (a int);
insert into T1 values (1);
drop database B37656;
drop database BUG37656;

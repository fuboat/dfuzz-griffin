create table t1 (i int) engine INNODB;
insert into t1 values (1);
create table t2 (i int) engine INNODB;
create database db2;
use db2;
create table t1 (i int) engine INNODB;
drop table t1;
drop database db2;

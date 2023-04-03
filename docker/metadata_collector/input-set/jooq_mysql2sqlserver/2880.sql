create table t1 (a int) engine innodb;
begin transaction;
insert into t1 values (1);
drop table t1;

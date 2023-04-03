create table t1 (a int) engine innodb;
insert into t1 values (1);
insert into t1 values (1);
drop table t1;

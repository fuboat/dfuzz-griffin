insert into t1 values (1);
create table t21 (i int) engine INNODB;
insert into t21 values (1);
create table t2 (i int) engine INNODB;
drop table t1;
drop table t2;
drop table t21;

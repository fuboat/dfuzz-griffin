create table t1 (i int identity(1, 1) not null, a int, primary key (i)) engine INNODB;
insert into t1 (a) select 1 union select 2 union select 3;
create table t21 (i int) engine INNODB;
insert into t21 values (1);
create table t2 (i int) engine INNODB;
drop table t2;
drop table t21;

create table t (a int identity(1, 1) not null) engine innodb;
insert into t values (0);
drop table t;

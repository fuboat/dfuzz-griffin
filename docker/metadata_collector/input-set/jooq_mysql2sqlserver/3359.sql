create table t1 (f text) engine innodb;
insert into t1 (f) values (replicate('b', 4096));
drop table t1;

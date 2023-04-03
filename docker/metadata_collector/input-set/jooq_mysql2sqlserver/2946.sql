create table t1 (i int) engine INNODB;
create table t2 (i int) engine INNODB;
create table t3 (a char(36)) engine INNODB;
select count(*) from t2;
select count(*) from t3;
drop table t1;
drop table t2;
drop table t3;

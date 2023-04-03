create table t1 (f1 int identity(1, 1) not null, f2 varchar(256), f3 text, primary key (f1)) engine innodb;
delete from t1;
drop table t1;

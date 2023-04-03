create table t3 (a int not null, b int, primary key (a)) engine innodb;
alter table t3 add d int;
drop table t3;

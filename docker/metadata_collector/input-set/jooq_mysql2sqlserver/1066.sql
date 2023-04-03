create table t2 (f1 int not null, f2 char(1), primary key (f1)) engine innodb;
begin transaction;
drop table t2;

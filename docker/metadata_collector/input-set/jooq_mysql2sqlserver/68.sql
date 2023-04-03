create table t (a varchar(60)) engine INNODB;
begin transaction;
insert into t values (1);
drop table t;

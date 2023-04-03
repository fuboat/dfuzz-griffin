create table t1 (a varchar(60)) engine INNODB;
begin transaction;
insert into t1 values (1);
drop table t1;

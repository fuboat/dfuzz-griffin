create table t1 (a int identity(1, 1) not null, b int, primary key (a)) engine innodb;
begin transaction;
insert into t1 (b) values (1);
insert into t1 (b) values (2);
commit;
drop table t1;

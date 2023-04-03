create table t1 (a int not null, primary key (a)) engine innodb;
insert into t1 values (1);
begin transaction;
begin transaction;
commit;
commit;

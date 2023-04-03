create table t2 (f1 int not null, f2 int, primary key (f1)) engine InnoDB;
insert into t2 values (1, 0);
insert into t2 values (2, 0);
begin transaction;
drop table t2;

create table t2 (f1 int) engine InnoDB;
insert into t2 values (6), (7), (8), (9), (10), (1);
begin transaction;
begin transaction;
commit;
drop table t2;

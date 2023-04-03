begin transaction;
insert into t1 values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
begin transaction;
update t1 set f1 = 100 where f1 = 10;
begin transaction;
drop table t1;

insert into t1 values (1, 1);
insert into t1 values (2, 3);
update t1 set c1 = 3 where c2 = 1;
drop table t1;
insert into t1 values (1, 2, 3);
update t1 set c2 = 2 where c1 = 1;
insert into t1 values (2, null, 4);
drop table t1;

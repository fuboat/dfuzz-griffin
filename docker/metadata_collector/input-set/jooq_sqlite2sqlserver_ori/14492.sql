create table t1 (a other, b other);
insert into t1 values (1, 2);
insert into t1 values (3, 4);
insert into t1 values (5, 6);
commit;
insert into t1 values (9, 10);
insert into t1 values (11, 12);
insert into t1 values (13, 14);

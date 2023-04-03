create table t1 (a other, b other, c other);
insert into t1 values (1, 2, 3);
insert into t1 values (1, null, 3);
insert into t1 values (null, 2, 3);
insert into t1 values (1, 2, null);
insert into t1 values (4, 5, 6);
create unique index i1 on t1(b, a, c);

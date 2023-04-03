create table t1 (a other, b other, c other);
create index t1x1 on t1(a, b);
insert into t1 values (1, null, 200);
create table t2 (x other, y other, z other);
insert into t2 values (1, null, 55);
insert into t1 values (2, 3, 400);
insert into t2 values (2, 3, 55);

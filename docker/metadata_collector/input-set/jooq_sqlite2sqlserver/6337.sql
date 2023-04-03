create table t1 (a TEXT, b TEXT, c TEXT);
create index t1x1 on t1(a, b);
insert into t1 values (1, null, 200);
create table t2 (x TEXT, y TEXT, z TEXT);
insert into t2 values (1, null, 55);
insert into t1 values (2, 3, 400);
insert into t2 values (2, 3, 55);

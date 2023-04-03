create table t1 (a text, b text);
insert into t1 values (null, 10), (0, 10), (10, 10);
create index t1ab on t1(a, b);
create table t2 (x text);
insert into t2 (x) values (null), (0), (10);

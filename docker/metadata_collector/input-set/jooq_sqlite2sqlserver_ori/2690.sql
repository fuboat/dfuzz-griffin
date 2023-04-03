create table t1 (a other, b other);
insert into t1 values (1, 2);
insert into t1 values (3, 4);
create index i1 on t1(a);

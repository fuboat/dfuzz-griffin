create table t1 (x other, y other);
create index i1 on t1(x, y);
insert into t1 values (1, 2);
insert into t1 values (3, 4);

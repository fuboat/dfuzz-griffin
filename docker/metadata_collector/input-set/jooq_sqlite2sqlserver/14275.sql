create table t1 (a TEXT, b TEXT, unique (a, b));
insert into t1 values (0, 0);
insert into t1 values (1, 2);
insert into t1 values (3, 4);
insert into t1 values (5, 6);

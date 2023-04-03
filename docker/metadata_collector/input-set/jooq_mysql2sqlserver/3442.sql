create table t1 (a int);
create table t2 (a int, b int);
insert into t1 select 1;
insert into t1 values (2), (3), (4), (5), (6);
insert into t1 values (2), (3), (4);

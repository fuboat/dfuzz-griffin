create table t1 (a other, b other);
create table log (x other);
insert into t1 values (1, 0);
insert into t1 values (2, 0);
insert into t1 values (3, 0);
create table t2 (a other);
insert into t2 values (1), (2), (3);
select * from t1;
select * from log;

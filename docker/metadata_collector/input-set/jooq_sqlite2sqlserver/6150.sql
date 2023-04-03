create table t1 (a TEXT, b TEXT);
create table log (x TEXT);
insert into t1 values (1, 0);
insert into t1 values (2, 0);
insert into t1 values (3, 0);
create table t2 (a TEXT);
insert into t2 values (1), (2), (3);
select * from t1;
select * from log;

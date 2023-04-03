create table t1 (a other, b other);
create table t2 (a other, b other);
create table t3 (a other, b other);
commit;
insert into t3 select * from t3;
insert into t3 select * from t3;
insert into t3 select * from t3;
insert into t3 select * from t3;
insert into t3 select * from t3;

create table t1 (a other, b other, c other);
create table t2 (a other, b other, c other);
insert into t2 select * from t2;
insert into t1 select * from t2;

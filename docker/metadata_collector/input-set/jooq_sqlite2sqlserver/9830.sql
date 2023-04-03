create table t1 (x UNIQUE);
insert into t1 values (1);
insert into t1 values (2);
insert into t1 select (x + 2) from t1;
insert into t1 select (x + 4) from t1;
insert into t1 select (x + 8) from t1;

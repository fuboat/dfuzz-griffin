create table t1 (a other);
insert into t1 values (1);
insert into t1 values (2);
insert into t1 select (a + 2) from t1;
insert into t1 select (a + 4) from t1;

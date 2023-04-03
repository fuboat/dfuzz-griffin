create table t1 (x other);
insert into t1 (x) values (1);
insert into t1 (x) values (2);
insert into t1 (x) select (x + 2) from t1;
insert into t1 (x) select (x + 4) from t1;
insert into t1 (x) select (x + 8) from t1;

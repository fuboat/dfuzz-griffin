create table t1 (x other);
insert into t1 select x from t1;
rollback;

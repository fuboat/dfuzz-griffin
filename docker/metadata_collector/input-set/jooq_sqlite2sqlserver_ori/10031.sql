create table t1 (x other);
select * into t2 from t1;
rollback;

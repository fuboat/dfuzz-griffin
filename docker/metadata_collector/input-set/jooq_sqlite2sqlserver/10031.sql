create table t1 (x TEXT);
select * into t2 from t1;
rollback;

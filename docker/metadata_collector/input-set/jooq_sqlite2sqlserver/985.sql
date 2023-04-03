create table t1 (x TEXT);
insert into t1 select x from t1;
rollback;

create table t1 (x TEXT);
insert into t1 values (1);
select * from t1;
insert into t1 values (2);
rollback;
select * from t1;

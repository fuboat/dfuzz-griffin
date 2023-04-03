create table t1 (a other, b other);
insert into t1 values (1, 2);
rollback;
select * from t1;

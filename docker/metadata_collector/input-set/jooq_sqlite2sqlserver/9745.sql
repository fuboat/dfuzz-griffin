create table t1 (a TEXT);
insert into t1 values (1), (2), (3);
select a from t1 where a > 2;
select a from t1 where a > 3;

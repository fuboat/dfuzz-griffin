create table t1 (a other, b other, unique (a, b));
select count(*) from t1;

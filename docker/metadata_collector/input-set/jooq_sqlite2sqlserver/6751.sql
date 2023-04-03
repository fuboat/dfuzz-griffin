create table t1 (a TEXT, b TEXT, unique (a, b));
select count(*) from t1;

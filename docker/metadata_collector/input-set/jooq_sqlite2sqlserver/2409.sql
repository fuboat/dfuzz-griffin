create table t1 (a TEXT, b TEXT, c TEXT);
insert into t1 values (1, 2, 3);
select greatest(a, b, c) from t1;
select least(a, b, c) from t1;
select coalesce(least(a, b, c), 999) from t1;
select coalesce(a, b, c) from t1;

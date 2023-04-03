create table t1 (x TEXT);
create unique index t1x on t1(x) where x = 1;
select * from t1;

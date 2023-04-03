create table t1 (a other, b other);
create index i1 on t1(a, b);
select count(*) from t1;

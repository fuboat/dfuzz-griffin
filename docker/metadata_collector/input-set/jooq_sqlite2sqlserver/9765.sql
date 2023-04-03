create table t1 (a TEXT, b TEXT);
create index i1 on t1(a, b);
select count(*) from t1;

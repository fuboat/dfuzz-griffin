create table t1 (a TEXT, b TEXT, c TEXT, unique (a));
commit;
select a from t1 order by b;

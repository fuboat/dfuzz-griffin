create table t1 (a other, b other, c other, unique (a));
commit;
select a from t1 order by b;

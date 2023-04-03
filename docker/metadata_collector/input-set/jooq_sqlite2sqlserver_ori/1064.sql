create table t1 (a other not null, b other, c other, primary key (a));
commit;
select a from t1 order by b;

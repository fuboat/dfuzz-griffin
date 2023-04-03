create table t1 (a TEXT not null, b TEXT, c TEXT, primary key (a));
commit;
select a from t1 order by b;

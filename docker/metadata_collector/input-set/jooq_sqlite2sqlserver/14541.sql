create table t1 (a TEXT, b TEXT);
select * from t1;
commit;
select * from t1 order by a;

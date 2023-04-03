create table t1 (a other, b other);
select * from t1;
commit;
select * from t1 order by a;

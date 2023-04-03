create table t1 (a other, b other);
create index i1 on t1(a, b);
delete from t1 where a = 10;
delete from t1 where a = 20;
delete from t1 where a = 30;
delete from t1 where a = 40;
select * from t1 order by rowid;

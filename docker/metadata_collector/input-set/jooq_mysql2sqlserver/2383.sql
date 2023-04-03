create table t1 (a int) row_format dynamic;
select * from t1;
select count(*) from t1;
drop table t1;

create table t1 (a other, b other);
commit;
select count(*) from t1;
delete from t1;
commit;
select count(*) from t1;

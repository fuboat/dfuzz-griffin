create table t1 (a TEXT, b TEXT);
commit;
select count(*) from t1;
delete from t1;
commit;
select count(*) from t1;

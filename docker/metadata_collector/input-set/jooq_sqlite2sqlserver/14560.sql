create table t1 (a TEXT, b TEXT);
insert into t2 select * from t1;
commit;
select count(*) from t1;

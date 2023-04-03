create table t1 (x TEXT, y TEXT);
delete from t2;
insert into t2 select * from t1;
commit;

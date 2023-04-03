create table t1 (x other, y other);
delete from t2;
insert into t2 select * from t1;
commit;

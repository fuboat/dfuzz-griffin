create table t1 (a TEXT, b TEXT);
insert into t1 values (1, 2);
delete from t1 where oid = 2;
commit;

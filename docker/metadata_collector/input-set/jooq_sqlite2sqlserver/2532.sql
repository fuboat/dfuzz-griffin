create table t1 (a TEXT, b TEXT);
delete from t1 where a = 1;
delete from t1 where a = 2;
insert into t1 values (1, 2);
commit;

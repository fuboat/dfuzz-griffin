create table t1 (a other, b other);
insert into t1 values (1, 2);
delete from t1 where oid = 2;
commit;

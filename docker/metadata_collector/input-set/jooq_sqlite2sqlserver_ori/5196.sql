create table t1 (a other, b other);
insert into t1 values (1, 2);
commit;
select * from t1;
insert into t1 values (3, 4);
rollback;
select * from t1;
insert into t1 (rowid, a, b) select (a + 3), b, b from t1;
commit;

create table t1 (a other, b other);
insert into t1 values (1, 2);
select * from t1;
commit;
insert into t1 values (3, 4);
insert into t1 values (5, 6);
insert into t1 values (7, 8);
select * from t1;

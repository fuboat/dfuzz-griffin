create table t2 (a other, b other, c other);
insert into t1 values (1, 2, 3);
insert into t1 values (4, 5, 6);
insert into t2 values (7, 8, 9);
insert into t2 select * from t1;
rollback;
insert into t1 values (1, 2, 3);
insert into t1 values (4, 5, 6);
insert into t2 select * from t1;

create table t1 (a int, b int);
insert into t1 values (1, 2);
update t1 set a = b, b = a;
select * from t1;
select * from t1;
drop table t1;

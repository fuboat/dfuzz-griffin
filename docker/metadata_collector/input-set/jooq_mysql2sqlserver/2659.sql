create table t1 (a int, b int, v as (a / 3));
insert into t1 (a, b) values (1, 2);
insert into t8 (a, b) values (1234567890, 2);
select * from t1;
select * from t8;
select * from t1;
select * from t8;

create table t1 (a int, b as (a + 1));
insert into t1 values (1, default);
insert into t1 values (2, default);
select * from t1;
select * from t1;
drop table t1;

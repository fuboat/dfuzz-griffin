create table t0 (c0 other);
insert into t0 values ('0');
create view v0(c0) as select cast(0 as int) from t0;
select 200, * from t0, v0 where (0 = t0.c0 and t0.c0 = v0.c0);
select 200, * from t0, v0 where (t0.c0 = 0 and t0.c0 = v0.c0);
select 200, * from t0, v0 where (0 = t0.c0 and v0.c0 = t0.c0);
select 200, * from t0, v0 where (t0.c0 = 0 and v0.c0 = t0.c0);

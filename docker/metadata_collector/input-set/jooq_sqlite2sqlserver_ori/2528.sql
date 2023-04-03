create table t0 (c0 other);
insert into t0 (c0) values ('val');
select * from t0 where case when (0 is distinct from 0 or not (0 is not distinct from 0 or t0.c0 = 1)) then 1 when not (0 is distinct from 0 or not (0 is not distinct from 0 or t0.c0 = 1)) then 0 end is not distinct from 0;
select case when case when (0 is distinct from 0 or not (0 is not distinct from 0 or t0.c0 = 1)) then 1 when not (0 is distinct from 0 or not (0 is not distinct from 0 or t0.c0 = 1)) then 0 end is not distinct from 0 then 1 else 0 end from t0;
select case when case when (0 is distinct from 0 or not (0 is not distinct from 0 or t0.c0 = 1)) then 1 when not (0 is distinct from 0 or not (0 is not distinct from 0 or t0.c0 = 1)) then 0 end is not distinct from 0 then 1 else 0 end from t0;
select case when (0 is distinct from 0 or not (0 is not distinct from 0 or t0.c0 = 1)) then 1 when not (0 is distinct from 0 or not (0 is not distinct from 0 or t0.c0 = 1)) then 0 end from t0;
select case when 0 is distinct from 0 then 1 else 0 end from t0;
select case when not (0 is not distinct from 0 or t0.c0 = 1) then 1 when not (not (0 is not distinct from 0 or t0.c0 = 1)) then 0 end from t0;

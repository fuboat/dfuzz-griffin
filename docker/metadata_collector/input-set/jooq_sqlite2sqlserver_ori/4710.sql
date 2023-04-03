create table t0 (a other);
create table t1 (b other);
insert into t1 values (1);
select * from v0 where not (v0.a is not distinct from 0);
select case when not (v0.a is not distinct from 0) then 1 else 0 end from v0;

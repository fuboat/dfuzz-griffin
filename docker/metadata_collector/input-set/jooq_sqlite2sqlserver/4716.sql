create table t0 (c0 int);
create view v0 as select case when (null = 1 and 5 <> 0) then 1 when not (null = 1 and 5 <> 0) then 0 end c0 from t0;
insert into t0 (c0) values (null);
select count(*) from v0 left outer join t0 on v0.c0 = 1;

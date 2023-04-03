create table t0 (c0 other);
insert into t0 (c0) values (0);
create view v1(c0, c1) as select cast(0.0 as numeric), count(*) over () from t0;
select v1.c0 from v1, t0 where v1.c0 = 0;

create table t0 (c0 as 1, c1 int, unique (c0));
insert into t0 values ('');
select *, case when 1 between cast(t0.c0 as text) and t0.c0 then 1 when not (1 between cast(t0.c0 as text) and t0.c0) then 0 end from t0;
select * from t0 where 1 between cast(t0.c0 as text) and t0.c0;
insert into t1 (b, c) values ('abc', 11), ('DEF', 22), ('ghi', 33);
select a from t1 where (b = 'DEF' and a = 'def');
create index t1bca on t1(b, c, a);

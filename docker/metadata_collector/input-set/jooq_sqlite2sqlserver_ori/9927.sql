with c(x) as (select [v].[c1] from (values (0), (1)) [v] ([c1])) select ((cast(c1.x as varchar(max)) + cast(c2.x as varchar(max))) + cast(c3.x as varchar(max))) from c c1, c c2, c c3;
with c(x) as (select [v].[c1] from (values (0), (1)) [v] ([c1])) select ((cast(c1.x as varchar(max)) + cast(c2.x as varchar(max))) + cast(c3.x as varchar(max))) from (select top 5 x from c) c1, (select top 6 x from c) c2, (select top 7 x from c) c3;
with c(x) as (select [v].[c1] from (values (0), (1)) [v] ([c1])) select (c2.x + (100 * (select sum((x + 1)) from c where c.x <= c2.x))) from c c2 where c2.x < 10;
create table t1 (x other);
insert into t1 (x) values (4);
create view t2(y) as with c(z) as (select [v].[c1] from (values (4), (5), (6)) [v] ([c1])) select (c1.z + (c2.z * 100) + (t1.x * 10000)) from t1, (select top 5 z from c) c1, (select top 5 z from c) c2;
select y from t2 order by y;
drop view t2;

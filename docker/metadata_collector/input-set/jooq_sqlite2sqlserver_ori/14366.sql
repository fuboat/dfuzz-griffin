create table t1 (x other);
insert into t1 values (1), (2), (3);
select [v].[c1] from (values (1)) [v] ([c1]) intersect select sum(x) over f from t1 window f as (order by x) order by 1;
select [v].[c1] from (values (8)) [v] ([c1]) except select sum(x) over f from t1 window f as (order by x) order by 1;
select [v].[c1] from (values (1)) [v] ([c1]) union select sum(x) over f from t1 window f as (order by x) order by 1;
select [v].[c1] from (values (count(*) over ())) [v] ([c1]);
select [v].[c1] from (values (count(*) over ()), (2)) [v] ([c1]);
select [v].[c1] from (values (2), (count(*) over ())) [v] ([c1]);
select [v].[c1] from (values (2), (3), (count(*) over ()), (4), (5)) [v] ([c1]);

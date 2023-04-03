create table t0 (c0 UNIQUE);
select first_value(0) over (order by (select 1));
select * from t0 where exists (select [alias_1].[v0], [alias_1].[v1] from (select first_value(0) over (order by (select 1)) [v0], 0 [v1]) [alias_1] where (c0 = [alias_1].[v0] and 0 = [alias_1].[v1]));
select * from t0 where exists (select [alias_1].[v0], [alias_1].[v1] from (select ntile(1) over (order by (select 1)) [v0], 0 [v1] from t0) [alias_1] where (t0.c0 = [alias_1].[v0] and 1 = [alias_1].[v1]));

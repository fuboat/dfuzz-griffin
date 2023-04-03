create table t0 (c0 other);
select ntile(1) over (order by (select 1));
select case when exists (select [alias_1].[v0], [alias_1].[v1] from (select min(c0) [v0], ntile(1) over (order by (select 1)) [v1]) [alias_1] where (0 = [alias_1].[v0] and 0 = [alias_1].[v1])) then 1 when not (exists (select [alias_2].[v0], [alias_2].[v1] from (select min(c0) [v0], ntile(1) over (order by (select 1)) [v1]) [alias_2] where (0 = [alias_2].[v0] and 0 = [alias_2].[v1]))) then 0 end from t0;
insert into t0 values (2), (1), (0);
select case when exists (select [alias_1].[v0], [alias_1].[v1] from (select min(c0) [v0], ntile(1) over (order by (select 1)) [v1]) [alias_1] where (0 = [alias_1].[v0] and 1 = [alias_1].[v1])) then 1 when not (exists (select [alias_2].[v0], [alias_2].[v1] from (select min(c0) [v0], ntile(1) over (order by (select 1)) [v1]) [alias_2] where (0 = [alias_2].[v0] and 1 = [alias_2].[v1]))) then 0 end from t0;

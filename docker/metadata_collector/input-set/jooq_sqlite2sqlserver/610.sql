create view dual(dummy) as select [v].[c1] from (values ('X')) [v] ([c1]);
with cte2 as (select avg(distinct 1)), cte1 as (select 1, (select 2571 from cte2) subquery1 group by 1) select (select 1324 from cte1) from cte1;

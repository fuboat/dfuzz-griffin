select 1;
select 1;
with x(x) as (select 1 union all select (x + 1) from x where x < 10000) select x into bigt from (select x from x) x;
drop table bigt;

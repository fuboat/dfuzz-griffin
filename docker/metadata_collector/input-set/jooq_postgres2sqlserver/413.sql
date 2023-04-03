create table few (id int, dataa text, datab text);
insert into few values (1, 'a', 'foo'), (2, 'a', 'bar'), (3, 'b', 'bar');
select few.dataa, count(*) from few where dataa = 'a' group by few.dataa order by 2;
with x(x) as (select 1 union all select (x + 1) from x where x < 4) select sum(cast(3 = any (select lag(x) over (order by x) from (select x from x) x) as int));
select * from fewmore;
drop table few;
drop table fewmore;

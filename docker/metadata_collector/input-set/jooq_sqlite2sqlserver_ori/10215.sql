create table t1 (a other, b other, c other, d other);
with c(x) as (select [v].[c1] from (values (1)) [v] ([c1]) union all select (x + 1) from c where x < 100) insert into t1 (a, b, c, d) select 100, (200 + (x / 2)), (300 + (x / 5)), x from c;
create index t1abc on t1(a, b, c);
update sqlite_stat1 set stat = '1000000 500000 500 50';
select d from t1 where (a = 99 and b in (200, 205, 201, 204) and c in (304, 302, 309, 308));
select d from t1 where (a = 100 and b in (200, 201, 202, 204) and c in (300, 302, 301, 305)) order by d;
create table t2 (e int, f text, unique (e));
select d, f from t1 left outer join t2 on e = d where (a = 100 and b in (200, 201, 202, 204) and c in (300, 302, 301, 305)) order by d;

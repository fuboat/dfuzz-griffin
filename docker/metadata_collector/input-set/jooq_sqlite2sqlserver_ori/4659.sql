create table t1 (a other, b other, c other, d other);
with c(x) as (select [v].[c1] from (values (0)) [v] ([c1]) union all select (x + 1) from c where x < 100) insert into t1 (a, b, c, d) select (x / 10), (x % 10), (x % 19), x from c;
create index t1abc on t1(a, b, c);
select top 2 * from t1 where c = 4 order by a, b;
drop index t1abc;
create index t1abd on t1(a, b, d);
select top 2 * from t1 where c = 4 order by a, b;

create table t1 (a other, b other, c other);
with c(x) as (select [v].[c1] from (values (0)) [v] ([c1]) union all select (x + 1) from c where x < 99) insert into t1 (a, b, c) select x, (x / 10), (x % 10) from c;
create index t1bc on t1(b, c);
select a from t1 where (b > 9 or b = 9) order by a;
select a from t1 where (b > 8 or (b = 8 and c > 7)) order by a;
select a from t1 where ((b = 8 and c > 7) or b > 8) order by a;
select a from t1 where ((b = 8 and c > 7) or 8 < b) order by a;
select a from t1 where ((b = 8 and c > 7) or (b > 8 and c not in (4, 5, 6))) order by a;

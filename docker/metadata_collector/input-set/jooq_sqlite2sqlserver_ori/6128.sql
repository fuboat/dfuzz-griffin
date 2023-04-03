create table t1 (a int not null, b int, primary key (a));
create index t1b on t1(b);
create table t2 (x int not null, y int, primary key (x));
create index t2y on t2(y);
with c(x) as (select [v].[c1] from (values (0)) [v] ([c1]) union all select (x + 1) from c where x < 49) insert into t1 (b) select -((x / 10) - 1) from c;
with c(x) as (select [v].[c1] from (values (-1)) [v] ([c1]) union all select (x + 1) from c where x < 19) insert into t2 (x, y) select -x, 1 from c;
select distinct y from t1, t2 where (b = x and b <> 1) order by y desc;

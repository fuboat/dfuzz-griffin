create table t1 (x other);
with c(x) as (select [v].[c1] from (values (1)) [v] ([c1]) union all select (x + 1) from c where x < 100) insert into t1 select x from c;
select rand() y from t1 order by 1;
select rand() y from t1 order by rand();
select rand() y from t1 order by rand();

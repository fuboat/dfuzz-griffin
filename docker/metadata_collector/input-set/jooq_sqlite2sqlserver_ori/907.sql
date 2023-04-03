create table t1 (a other);
with c(x) as (select [v].[c1] from (values (1)) [v] ([c1]) union all select (x + 1) from c where x < 100) insert into t1 (a) select x from c;
create table empty (x other);
select count(*) from t1;
select count(*) from t1, t1, t1, t1, t1, t1, empty;

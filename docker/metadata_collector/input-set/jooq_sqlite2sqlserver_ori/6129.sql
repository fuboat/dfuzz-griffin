create table t1 (a other, b other);
create index t1a on t1(a, b);
with c(x) as (select [v].[c1] from (values (1)) [v] ([c1]) union all select (x + 1) from c where x < 100) insert into t1 (a, b) select 1, 'no' from c;
insert into t1 (a, b) values (1, 'yes');
insert into t2 values ('yes');
select distinct a from t1, t2 where x = b;

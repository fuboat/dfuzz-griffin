create table t1 (a other not null, b other not null, primary key (a, b));
insert into t1 values (1, 2);
insert into t1 values (2, 4);
insert into t1 values (1, 5);
delete from t1 where a = 1;
select * from t1;
with c(x) as (select [v].[c1] from (values (1)) [v] ([c1]) union all select (x + 1) from c where x < 100) insert into t1 (a, b) select x, (x + 1) from c;
delete from t1;

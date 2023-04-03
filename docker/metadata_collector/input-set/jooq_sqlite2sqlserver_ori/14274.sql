create table t1 (a other);
insert into t1 values (5), (null), ('seventeen');
select (select (max(x) over (order by x) / min(x) over ())) from (select (select sum(a) from t1) x from t1) [alias_60212028];

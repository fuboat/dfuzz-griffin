create table t1 (a other);
insert into t1 values (1);
insert into t1 values (2);
insert into t1 values (3);
select (select (max(x) over (order by x) + min(x) over (order by x))) from (select (select sum(a) from t1) x from t1) [alias_60212028];
select (select (max(x) over (order by x) + min(x) over (order by x))) from (select (select sum(a) from t1 group by a) x from t1) [alias_9698643];

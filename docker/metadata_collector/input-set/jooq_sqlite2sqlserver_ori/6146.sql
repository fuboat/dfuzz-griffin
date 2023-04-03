create table t1 (x other);
with d(y) as (select 1 union all select (y + 1) from d where y < 47) insert into t1 select y from d;
select count(x) from t1;
drop table t1;
create table t1 (x other);
alter table t1 add b other;

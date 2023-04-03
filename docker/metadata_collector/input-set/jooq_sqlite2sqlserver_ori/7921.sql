create table t1 (a other);
create table t2 (y other);
select sum(a) over (order by a) from t1 order by (select sum(y) from t2);

create table t1 (a TEXT);
create table t2 (y TEXT);
select sum(a) over (order by a) from t1 order by (select sum(y) from t2);

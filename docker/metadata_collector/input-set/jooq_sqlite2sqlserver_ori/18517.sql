create table t1 (x other);
insert into t1 values (null), (1), (2), (3), (4), (5);
select min(x) from t1;
select min(x) over win from t1 window win as (order by rowid rows between 1 preceding and 1 following);

create table t1 (a int);
insert into t1 values (10), (15), (20), (20), (25), (30), (30), (50);
create table t3 (x int, y varchar(max));
insert into t3 (x, y) values (10, 'ten'), ('15', 'fifteen'), (30, 'thirty');
select a, (select y from t3 where x = a) from t1 order by a;
select a, (select y from t3 where x = a), sum(a) over (order by a) from t1 order by a;
select a, sum(a) over win from t1 window win as (order by a rows between unbounded preceding and current row);
select a, sum(a) over win from t1 window win as (order by a rows between unbounded preceding and current row);
select a, sum(a) over win from t1 window win as (order by a rows between unbounded preceding and current row);

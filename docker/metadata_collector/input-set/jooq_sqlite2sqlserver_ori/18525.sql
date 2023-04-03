create table t1 (a other, b other);
insert into t1 values (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), ('a', 6), ('b', 7), ('c', 8), ('d', 9), ('e', 10);
select a, sum(b) over (order by a) from t1;
select a, sum(b) over (order by a range between 1 preceding and 1 following) from t1;
select a, sum(b) over (order by a desc range between 1 preceding and 1 following) from t1 order by a asc;
select a, sum(b) over (order by a range between 2 preceding and 1 following) from t1;
select a, sum(b) over (order by a desc range between 1 preceding and 2 following) from t1 order by a asc;

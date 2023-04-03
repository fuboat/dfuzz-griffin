create table t1 (a TEXT, b TEXT);
insert into t1 values (null, 100), (null, 100), (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), ('a', 6), ('b', 7), ('c', 8), ('d', 9), ('e', 10);
select a, sum(b) over (order by a) from t1;
select a, sum(b) over (order by a range between 1 preceding and 1 following) from t1;
select a, sum(b) over (order by a desc range between 1 preceding and 1 following) from t1 order by a asc;
select a, sum(b) over (order by a range between 2 preceding and 1 following) from t1;
select a, sum(b) over (order by a desc range between 1 preceding and 2 following) from t1 order by a asc;
create table keyword_tab (current TEXT, exclude TEXT, filter TEXT, following TEXT, groups TEXT, no TEXT, TEXTs TEXT, over TEXT, partition TEXT, preceding TEXT, range TEXT, ties TEXT, unbounded TEXT, window TEXT);
select current, exclude, filter, following, groups, no, TEXTs, over, partition, preceding, range, ties, unbounded, window from keyword_tab;

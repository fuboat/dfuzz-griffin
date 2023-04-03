create table t1 (a other, b other);
insert into t1 (a, b) values (0, 0), (1, 1), (2, 4), (3, 9), (4, 99);
select rowid, a, b, sum(a) over () from t1 order by count(b);

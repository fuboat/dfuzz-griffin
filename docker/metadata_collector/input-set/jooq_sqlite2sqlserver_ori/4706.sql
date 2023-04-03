create table t1 (a other);
insert into t1 values (1), (2), (3);
create view v2 as select a, 1 b from t1;
create table t3 (x other);
insert into t3 values (2), (4);
select *, '|' from t3 left outer join v2 on a = x where b = 1;
select *, '|' from t3 left outer join v2 on a = x where (b + 1) = x;
select *, '|' from t3 left outer join v2 on a = x order by b;

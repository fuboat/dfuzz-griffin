create table t1 (a other, c other);
create index i1 on t1(a);
insert into t1 values (7, 997);
insert into t1 values (8, 997);
insert into t1 values ('abc', 1001);
select a, sum(c) over (order by a range between 2 following and current row) from t1;
select a, sum(c) over (order by a range between 2 following and current row exclude no others) from t1;

create table t1 (a other, b other);
insert into t1 values (null, 1);
create index i1 on t1(a desc);
select min(a), b from t1;
select min(a), b from t1 where a < 50;
insert into t1 values (2, 2);

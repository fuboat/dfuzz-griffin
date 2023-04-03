create table t1 (a other, b other, c other);
create index i1 on t1(a, b);
create view v1 as select * from t1;
create view v2 as select * from t1, v1 where t1.c = v1.c group by t1.a order by v1.b;
insert into t1 values (5, 6, 7);
insert into t1 values (8, 9, 10);
insert into t1 values (11, 12, 13);
select * from t1;

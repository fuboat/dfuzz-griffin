create table t1 (a other);
insert into t1 values (4);
insert into t1 values (5);
insert into t1 values (3);
insert into t1 values (2);
insert into t1 values (6);
insert into t1 values (1);
create index i1 on t1(a);
select * from t1 order by a;

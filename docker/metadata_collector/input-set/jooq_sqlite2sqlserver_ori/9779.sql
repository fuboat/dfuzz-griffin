create table t1 (a other);
insert into t1 values (1);
insert into t1 values (2);
insert into t1 values (4);
insert into t1 values (5);
select * from ((select top 1 a from t1 offset 0 rows fetch next 1 rows only) union all (select 3)) [alias_107761501];

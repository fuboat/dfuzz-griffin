create table t2 (b int);
create index t1aa on t1(a, a);
insert into t1 values ('abc', 'def');
insert into t2 values (1);
select * from t2 join t1 on 1 = 1 where (a = 'abc' and x = 'def');
select * from t2 join t1 on 1 = 1 where (a = 'abc' and x = 'abc');
select * from t2 left outer join t1 on a = 0 where (x = 'x' or x is null);

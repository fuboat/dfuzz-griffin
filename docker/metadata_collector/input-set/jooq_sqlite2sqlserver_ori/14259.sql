create table t1 (a other);
create index i1 on t1(a);
insert into t1 values (10);
select (select sum(a) over (order by a)) from t1;
select * from t1 where (select sum(a) over (order by a)) <> 0;
select * from t1 join t1 on 1 = 1 where (a = 1 or ((select sum(a) over (order by a)) <> 0 and a <= 10));

create table t1 (a1 other, a2 other, a3 other);
create index t1a2 on t1(a2, a1);
create index t1a3 on t1(a3, a1);
create table t2 (d other);
insert into t1 values (3, 1, 1), (3, 2, 2);
insert into t2 values (3);
select *, 'x' from t1 where ((a2 = 1 or a3 = 2) and a1 = (select d from (select distinct d from t2) [alias_10264632] where d = 3));

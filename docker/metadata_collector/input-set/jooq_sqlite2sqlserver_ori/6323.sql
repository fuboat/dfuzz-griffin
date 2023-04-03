create table t1 (c0 other, c1 other);
create table t2 (c0 int, unique (c0));
insert into t1 (c0, c1) values (0, 0), (0, null);
insert into t2 (c0) values (1);
select top 100 t2.c0, t1.c1 from t1, t2 where (t2.rowid <= 'a' or t1.c0 <= t2.c0);
select 1, null intersect select * from (select top 100 t2.c0, t1.c1 from t1, t2 where (t2.rowid <= 'a' or t1.c0 <= t2.c0) order by 'a' desc) [alias_114618960];

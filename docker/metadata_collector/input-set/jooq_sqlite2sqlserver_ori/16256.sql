create table t1 (x int, y real);
insert into t1 values (11, 11);
select (x / 10), (y / 10) from t1;
select (x / 10), (y / 10) from (select * from t1) [alias_30307929];
select (x / 10), (y / 10) from (select * from t1 order by (select 0) offset 0 rows fetch next 5 rows only) [alias_27032538];
select (x / 10), (y / 10) from (select * from t1 order by (select 0) offset 0 rows fetch next 5 rows only) [alias_27032538] order by (select 0) offset 0 rows fetch next 5 rows only;
select (a.x / 10), (a.y / 10) from (select * from t1 order by (select 0) offset 0 rows fetch next 5 rows only) a, t1 b where a.x = b.x order by (select 0) offset 0 rows fetch next 5 rows only;
create view v1 as select top 5 * from t1;
select (a.x / 10), (a.y / 10) from v1 a, t1 b where a.x = b.x order by (select 0) offset 0 rows fetch next 5 rows only;

create table t0 (c0 other);
create table t1 (c1 other, c2 AS);
insert into t0 values (0);
drop table t1;
insert into t1 (c1) values (1), (null);
select * from t1;
select c0, c1, c2 from t0 left outer join t1 on c0 = c1;

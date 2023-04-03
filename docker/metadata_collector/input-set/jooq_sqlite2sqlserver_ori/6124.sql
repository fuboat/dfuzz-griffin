create table t1 (a int not null, primary key (a));
create table t3 (a int not null, primary key (a));
create table t4 (x other);
create table t5 (y other);
insert into t5 values (1), (2), (2);
insert into t1 values (2);
insert into t3 values (2);
insert into t4 values (2);
with t2(b) as (select distinct top 9223372036854775807 y from t5 order by y) select * from t4 cross join t3 cross join t1 where (t1.a = t3.a and (select count(*) from t2 y where t4.x <> 'abc') = t1.a);

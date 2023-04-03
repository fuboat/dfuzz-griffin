create table t1 (a other);
insert into t1 (a) values (104);
create table t2 (b other);
insert into t2 (b) values (104);
create table t3 (c other);
insert into t3 (c) values (104);
create table t4 (d other);
insert into t4 (d) values (104);
select * from t1 join t2 on t1.a = t2.b where t2.b in (select t3.c from t3 where t3.c in (select d from (select distinct d from t4) x where x.d = 104));

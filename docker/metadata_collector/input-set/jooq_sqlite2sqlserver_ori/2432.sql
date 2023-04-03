create table t1 (a other, b other);
insert into t1 values (1, 11);
insert into t1 values (2, 22);
insert into t1 select (a + 2), (b + 22) from t1;
insert into t1 select (a + 4), (b + 44) from t1;
create table t2 (c other, d other);
insert into t2 select a, (900 + b) from t1;
select b, d from t1 join t2 on a = c order by b;

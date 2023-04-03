create table t1 (a other, b other);
insert into t1 values (1, 2);
select a, (b + 1) b_plus_one from t1 where a = 1;
select a, (b + 1) b_plus_one from t1 where (a = 1 or b_plus_one = 1);
select a, (b + 1) b_plus_one from t1 where case when a = 1 then 1 else b_plus_one end <> 0;
create table t2 (c other, d other);
insert into t2 values (3, 4);
select a, (b + 1) b_plus_one, c, d from t1 left outer join t2 on (a = c and d = b_plus_one);

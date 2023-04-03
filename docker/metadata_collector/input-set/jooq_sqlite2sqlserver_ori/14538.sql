create table t1 (a other, b other);
create table t2 (c other, d other);
select j1.b from (select * from t1 join t2 on a = c) j1;
select j1.b from (select * from t1 join t2 on a = c) j1;

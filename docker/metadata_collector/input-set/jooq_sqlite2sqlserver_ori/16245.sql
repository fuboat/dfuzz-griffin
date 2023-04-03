create table t1 (a int not null, b other, c other, d other, e other, primary key (a));
insert into t1 values (1, 20, 30, 40, 50), (3, 60, 70, 80, 90);
create table t2 (x int not null, primary key (x));
insert into t2 values (2);
create table t3 (z other);
insert into t3 values (2), (2), (2), (2);
select a, (b + c) from t1 union all select x, 5 from t2 join t3 on z = x where x = 2 order by a;
select a, (b + c + d) from t1 union all select x, 5 from t2 join t3 on z = x where x = 2 order by a;
select a, (b + c + d + e) from t1 union all select x, 5 from t2 join t3 on z = x where x = 2 order by a;

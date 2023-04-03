create table t2 (a other, b other, c other);
create index i2 on t2(a, b);
insert into t2 values (1, 1, 1);
insert into t2 values (1, null, 2);
insert into t2 values (1, null, 3);
insert into t2 values (1, 4, 4);
select * from t2 where a = 1 order by iif(b is not null, 0, 1), b;
select * from t2 where a = 1 order by iif(b is not null, 1, 0), b desc;

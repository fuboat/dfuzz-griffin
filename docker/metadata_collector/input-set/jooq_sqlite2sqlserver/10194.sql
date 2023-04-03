insert into t0 (c0) values (0);
insert into t1 values (10);
select 123 from t1 join t1 on t1.x = t1.x;
create index t1y on t1(y);
create index t1x on t1(x);
select 123 from t1 join t1 on t1.x = t1.x;

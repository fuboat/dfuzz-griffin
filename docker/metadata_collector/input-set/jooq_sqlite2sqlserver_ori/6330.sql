create table t1 (x other, y other, z other);
create table t2 (a other, b other);
insert into t1 values (1000, 2000, 3000);
insert into t2 values (null, null);
select * from t2;

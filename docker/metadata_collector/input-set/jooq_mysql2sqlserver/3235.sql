create table t1 (a datetime2);
insert into t1 values (null);
insert into t1 values ('2001-01-01 10:20:30');
select * into t2 from t1;

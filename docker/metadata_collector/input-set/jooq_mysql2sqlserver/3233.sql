create table t1 (a date);
insert into t1 values (null);
insert into t1 values ('2001-01-01');
select * into t2 from t1;
select * from t2;

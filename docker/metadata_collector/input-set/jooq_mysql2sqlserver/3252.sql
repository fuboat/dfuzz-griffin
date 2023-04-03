insert into t1 values (null), (null), (null);
select * from t1;
drop table t1;
insert into t2 (created) values (current_timestamp);
select * from t2;
select * into t5 from t4;
select * from t2;
drop table t4;

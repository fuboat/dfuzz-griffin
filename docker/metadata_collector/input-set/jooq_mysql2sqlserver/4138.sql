create table t1 (ts datetime2(3), t time(3), dt datetime2(3));
insert into t1 values ('2016-02-15 12:50:06.123', '12:50:06.123', '2016-02-15 12:50:06.123');
select * from t1;
drop table t1;

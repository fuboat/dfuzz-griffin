insert into t1 values ('AAA', 'BBB');
create table t2 (z other);
insert into t2 values ('t2');
insert into t3 values ('AAA', 'AAA');
select * from t1 join t2 on (x = y and y = 'AAA');
select * from t3 join t2 on (x = y and y = 'AAA');

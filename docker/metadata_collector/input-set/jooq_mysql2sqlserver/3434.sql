create table t1 (a int not null, primary key (a));
insert into t1 values (1), (2), (3), (4), (5);
update t1 set a = (a * 10);
select * from t1;
drop table t1;

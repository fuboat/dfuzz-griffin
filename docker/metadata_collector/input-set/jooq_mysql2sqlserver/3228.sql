create table t1 (a int identity(1, 1) not null, b int, primary key (a));
insert into t1 values (null, 1);
select * from t1;
drop table t1;

create table t1 (a int not null, primary key (a));
insert into t1 values (1), (2), (3);
select * from t1;
drop table t1;

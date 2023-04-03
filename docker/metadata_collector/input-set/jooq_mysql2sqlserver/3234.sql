create table t1 (a int not null, primary key (a));
insert into t1 values (0);
insert into t1 values (1);
select * from t1;
insert into t1 values (2);
select * from t1;
select * from t1;

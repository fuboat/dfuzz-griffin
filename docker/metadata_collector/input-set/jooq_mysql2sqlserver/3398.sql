create table t1 (a int not null, primary key (a));
insert into t1 values (1);
create table t2 (a int);
insert into t2 values (1);
select * from t1;
drop table t1;

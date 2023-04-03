create table t1 (n int not null, primary key (n));
insert into t1 values (1);
create table t2 (n int);
insert into t2 values (1);
insert into t1 values (2);
select * from t1;

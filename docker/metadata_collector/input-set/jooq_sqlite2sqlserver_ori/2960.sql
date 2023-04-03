create table t1 (a int not null, b UNIQUE, c UNIQUE, primary key (a));
insert into t1 values (1, 1, 1);
insert into t1 values (2, 2, 2);
select * from t1;

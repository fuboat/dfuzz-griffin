create table t1 (a int not null, b other, primary key (a));
insert into t1 values (1, 2);
select * from t1;
select * from t1 order by a;

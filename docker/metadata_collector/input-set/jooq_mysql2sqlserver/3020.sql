create table t1 (n int not null, primary key (n));
insert into t1 values (10), (45), (90);
select * from t1 order by n;
drop table t1;

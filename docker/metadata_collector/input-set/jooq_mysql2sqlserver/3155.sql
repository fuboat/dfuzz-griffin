create table t1 (n int);
insert into t1 values (1);
insert into t1 values (2);
insert into t1 values (3);
insert into t1 values (4);
select * from t1 order by n;
drop table t1;

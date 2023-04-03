create table t0 (a int);
insert into t0 values (0), (1), (2), (3), (4);
create table t1 (a int, b int); create index [t1_a_idx] on t1(a);;
insert into t1 select a, a from t0;
create table t2 (a int not null, b int, primary key (a));
insert into t2 select * from t1;
update t1 set a = 3, b = 11 where a = 4;
update t2 set b = 11 where a = 3;

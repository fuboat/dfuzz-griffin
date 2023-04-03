create table t1 (pk int not null, a int, primary key (pk)) engine InnoDB; create index [t1_a_idx] on t1(a);;
insert into t1 values (1, 1);
insert into t1 values (2, 2);
select * from t1;
drop table t1;

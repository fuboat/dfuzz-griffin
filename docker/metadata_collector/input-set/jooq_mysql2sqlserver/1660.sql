create table t1 (a int identity(1, 1) not null, b char(1), c int, primary key (a)) engine InnoDB stats_persistent 0; create index [t1_b_idx] on t1(b);;
select top 3 b from t1;
delete from t1 where a = 1;
drop table t1;

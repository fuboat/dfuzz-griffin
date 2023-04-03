create table t1 (pk int, i int) engine InnoDB; create index [t1_i_idx] on t1(i);;
insert into t1 values (1, 1), (2, 2);
select * from t1;
alter table t1 add j int;
alter table t1 add primary key (pk);

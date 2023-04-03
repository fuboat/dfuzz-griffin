create table t1 (i int, t text) engine InnoDB; create index [t1_t_idx] on t1(t);;
insert into t1 values (1, 'foo');
drop table t1;

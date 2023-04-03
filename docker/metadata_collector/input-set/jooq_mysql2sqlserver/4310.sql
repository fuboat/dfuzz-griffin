insert into t1 values (null, 0);
drop table t1;
insert into t1 (id) select 100;
select * from t1;
drop table t1;
create table t1 (i int default null, d1 date default null, d2 date not null, t as i persisted) engine MyISAM; create index [t1_t_idx] on t1(t);;
select * from t1 where d2 < d1;
drop table t1;

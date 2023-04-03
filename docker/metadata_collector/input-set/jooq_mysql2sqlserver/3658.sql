create table t (b point not null, d point not null) engine innodb; create index [t_d_idx] on t(d); create index [t_b_idx] on t(b);;
delete from t;
commit;

create table t (a varchar(40) not null, b varchar(40), c varchar(40), d varchar(40), primary key (a)) engine INNODB; create index [t_b_c_d_idx] on t(b, c, d);;
commit;
select count(*) from t;
drop table t;

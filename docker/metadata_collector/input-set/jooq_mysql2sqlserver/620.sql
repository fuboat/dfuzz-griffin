create table t (a int not null, b int, c as b, primary key (a)); create index [t_c_idx] on t(c);;
insert into t (a, b) values (10, 1);
drop table t;

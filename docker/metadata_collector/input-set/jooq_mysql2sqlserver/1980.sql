create table t (a int) engine innodb;
create table s (b as 1, c int, d as 1) engine innodb; create index [s_d_idx] on s(d);;
insert into t (a) values ((select d from s with (rowlock, updlock)));
drop table t1;
create table t1 (col1 int not null, col2 int default null, col3 int not null, col4 int default null) engine innodb;
drop table t1;
rollback;

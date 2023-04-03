create table t2 (a int, b int) engine innodb; create index [t2_a_idx] on t2(a); create index [t2_b_idx] on t2(b);;
drop table t2;

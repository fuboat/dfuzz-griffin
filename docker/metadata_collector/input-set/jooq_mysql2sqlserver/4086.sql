create table t6 (c1 varchar(1) not null, constraint [t6_c1_chk] check (c1 in ('a', 'b', 'c')));
drop table t6;

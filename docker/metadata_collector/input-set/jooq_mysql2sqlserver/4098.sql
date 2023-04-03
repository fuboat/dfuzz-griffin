create table t7 (c1 varchar(1) not null, constraint [t7_c1_chk] check (c1 in ('a', 'b', 'c')));
drop table t7;

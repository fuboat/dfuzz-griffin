create table t1 (pk int not null, a int, primary key (pk));
insert into t1 values (1, 1), (2, 2), (3, 3), (4, 4);
drop table t1;

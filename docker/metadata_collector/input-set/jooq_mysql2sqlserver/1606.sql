create table t1 (a int not null, primary key (a)) engine InnoDB stats_persistent 0;
insert into t1 values (1);
insert into t1 values (5);
insert into t1 values (4);
insert into t1 values (2);
drop table t1;

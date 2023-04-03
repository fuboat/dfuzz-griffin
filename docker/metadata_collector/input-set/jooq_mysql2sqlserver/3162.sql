select @@global.log_slave_updates;
create table t1 (a int not null, b int, primary key (a));
insert into t1 values (1, 1);
insert into t1 values (2, 1);
select @@global.log_slave_updates;
insert into t1 values (4, 2);
insert into t1 values (5, 1);
insert into t1 values (6, 1);
drop table t1;

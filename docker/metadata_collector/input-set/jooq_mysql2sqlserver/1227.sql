create table t4 (f1 int identity(1, 1) not null, primary key (f1)) engine InnoDB auto_increment 1234;
insert into t4 values (default), (default), (default), (default), (default);
truncate table t4;
drop table t4;

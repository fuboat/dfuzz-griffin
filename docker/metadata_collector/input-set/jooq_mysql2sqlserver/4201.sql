create table t1 (a int not null, primary key (a)) engine InnoDB;
insert into t1 values (1), (2);
truncate table t1;
drop table t1;

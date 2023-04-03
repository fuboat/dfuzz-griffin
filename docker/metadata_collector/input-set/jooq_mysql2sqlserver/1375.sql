create table t1 (a int not null, primary key (a)) engine innodb;
insert into t1 values (0);
drop table t1;

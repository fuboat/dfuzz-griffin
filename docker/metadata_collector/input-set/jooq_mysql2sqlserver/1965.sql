create table t1 (a int not null, primary key (a)) engine innodb;
insert into t1 values (1);
drop table t1;
create table t2 (a int not null, primary key (a)) engine innodb;
insert into t2 values (1);
drop table t2;

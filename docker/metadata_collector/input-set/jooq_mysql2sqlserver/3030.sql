create table t1 (a int) engine innodb;
create table t2 (i1 int identity(1, 1) not null, a int, primary key (i1)) engine innodb;
create table t3 (i1 int identity(1, 1) not null, a int, primary key (i1)) engine innodb;
insert into t2 (a) values (2), (3);
commit;
commit;
drop table t1;
drop table t2;
drop table t3;

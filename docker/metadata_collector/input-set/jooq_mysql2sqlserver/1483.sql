create table t1 (i int not null, primary key (i)) engine INNODB;
create table t2 (i int not null, primary key (i)) engine INNODB;
create table t3 (i int) engine INNODB;
create table t10 (i int not null, primary key (i)) engine INNODB;
drop table t1;
drop table t2;
drop table t3;

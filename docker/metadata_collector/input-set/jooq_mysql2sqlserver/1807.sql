create database enctests;
use enctests;
create table t1 (a int not null, b char(200), primary key (a)) engine innodb;
create table t2 (a int not null, b char(200), primary key (a)) engine innodb row_format compressed;
insert into t1 values (1, 'secredmessage');
insert into t2 values (1, 'secredmessage');

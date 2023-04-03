create table t1 (a int not null, b text, primary key (a)) engine Innodb;
insert into t1 (a) values (1);
drop table t1;

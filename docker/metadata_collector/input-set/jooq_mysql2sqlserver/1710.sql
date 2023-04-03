create table t1 (pk int identity(1, 1) not null, c varchar(256), primary key (pk)) engine INNODB;
drop table t1;
create table t2 (a int not null, primary key (a)) engine innodb;
insert into t2 values (1);
commit;

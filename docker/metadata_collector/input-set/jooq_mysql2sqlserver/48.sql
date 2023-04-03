create table t1 (a int identity(1, 1) not null, b char(20)) engine InnoDB;
insert into t1 (b) values ('one'), ('two'), ('three');
drop table t1;

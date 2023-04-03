create table t (a int identity(1, 1) not null) engine InnoDB;
insert into t default values;
drop table t;

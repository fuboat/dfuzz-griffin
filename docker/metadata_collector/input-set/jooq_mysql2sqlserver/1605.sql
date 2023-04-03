create table t1 (a int identity(1, 1) not null, b text, primary key (a)) engine InnoDB;
insert into t1 (b) values ('corrupt me');

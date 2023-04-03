create table t (a int not null, b int not null, primary key (a)) engine InnoDB;
insert into t values (1, 2), (2, 3);
drop table t;

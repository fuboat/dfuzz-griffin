create table t (a int not null, b int not null, primary key (a), unique (b)) engine InnoDB;
drop table t;

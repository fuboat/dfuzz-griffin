create table t1 (f1 int not null, primary key (f1)) engine InnoDB;
create table t2 (f1 int not null, primary key (f1), constraint c1 foreign key (f1) references t1 (f1)) engine innodb;

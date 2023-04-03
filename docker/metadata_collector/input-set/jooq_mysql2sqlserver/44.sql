create table t2 (pk int not null, primary key (pk)) engine InnoDB;
insert into t2 (pk) values (1);
save transaction sp;

create table t1 (f1 int not null, primary key (f1)) engine InnoDB;
insert into t1 values (1);
insert into t1 values (2);
drop table t1;

create table t1 (a bigint not null, primary key (a)) engine InnoDB;
insert into t1 values (1);
insert into t1 values (2);
drop table t1;

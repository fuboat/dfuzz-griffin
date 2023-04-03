create table t1 (f1 int) engine InnoDB;
insert into t1 values (1);
rollback;
drop table t1;

create global temporary table t1 (a int) engine InnoDB;
create table t2 (a int) engine InnoDB;
insert into t1 values (1);
insert into t2 values (2);
drop table t2;
drop table t1;

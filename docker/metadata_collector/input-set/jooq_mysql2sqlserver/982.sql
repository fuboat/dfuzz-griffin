create global temporary table t2 (f1 int) engine MyISAM;
create table t3 (f1 int) engine InnoDB;
create global temporary table t4 (f1 int) engine InnoDB;
create table t5 (f1 int);
begin transaction;
insert into t5 values (1);
commit;

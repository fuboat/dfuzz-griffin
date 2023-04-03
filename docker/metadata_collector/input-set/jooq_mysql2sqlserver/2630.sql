begin transaction;
create table t1 (f1 int) engine InnoDB;
insert into t1 values (1), (2);
commit;
insert into t1 values (3), (4);
commit;

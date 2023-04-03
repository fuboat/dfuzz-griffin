create table t2 (c1 int) engine InnoDB;
insert into t2 values (1);
commit;
rollback;

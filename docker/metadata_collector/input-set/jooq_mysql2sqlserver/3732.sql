create table t2 (s1 int) engine InnoDB;
create table t3 (s1 int) engine InnoDB;
begin transaction;
rollback;
rollback;
rollback;
rollback;
rollback;
rollback;

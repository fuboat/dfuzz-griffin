create table t1 (j varbinary(max)) engine InnoDB;
insert into t1 values (replicate('abcdefghijklmnopqrstuvwxyz', 200));
commit;
drop table t1;

create table t2 (j int identity(1, 1) not null, i int, v as i) engine InnoDB row_format redundant;
create table t3 (i int, v as i) engine InnoDB;
create table t4 (i int, v as i) engine InnoDB row_format redundant;
rollback;

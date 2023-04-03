create table t2 (f1 int not null, primary key (f1)) engine InnoDB;
insert into t2 values (21);
insert into t2 values (22);
commit;

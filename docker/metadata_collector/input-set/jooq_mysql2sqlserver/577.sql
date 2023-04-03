create table t1 (id int not null, primary key (id)) engine InnoDB;
insert into t1 values (1), (2), (3);
commit;

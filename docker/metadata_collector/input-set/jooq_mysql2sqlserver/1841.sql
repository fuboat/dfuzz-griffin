create table t2 (id int not null, a varchar(255), primary key (id)) engine InnoDB;
create table t4 (id int, a varchar(255)) engine InnoDB;
commit;
alter table t2 add b int default 2;
alter table t4 add c int default 5;

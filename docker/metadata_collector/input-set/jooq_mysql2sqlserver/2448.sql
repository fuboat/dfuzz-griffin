create table t2 (f varchar(10) null) engine InnoDB;
insert into t2 values (null), ('g'), ('e'), ('g');
create table t3 (f1 varchar(10) not null, f2 varchar(10) null, f3 bigint null) engine InnoDB;
insert into t3 values ('k', 'n', 9), ('y', 'b', 8), ('m', 'w', 6);
create table t4 (f int null) engine InnoDB;
insert into t4 values (8), (9);
commit;

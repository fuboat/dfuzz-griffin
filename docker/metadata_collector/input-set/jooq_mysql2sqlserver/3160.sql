create table t1 (a int not null, b varchar(10), primary key (a)) engine InnoDB;
insert into t1 values (1, [m1]);
insert into t1 values (2, [m2]), (3, [m3]), (4, [m4]);
drop table t1;

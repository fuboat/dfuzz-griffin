create table t1 (a int not null, b varchar(100), primary key (a)) engine InnoDB;
insert into t1 values (1, [a]);
insert into t1 values (10000, [domain 10]);
insert into t1 values (20000, [domain 20]);
insert into t1 values (100001, [And even more]);
drop table t1;

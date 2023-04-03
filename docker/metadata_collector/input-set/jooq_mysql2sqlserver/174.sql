create global temporary table tmp_1 (c int);
create table t1 (a int) engine MyISAM;
create table t2 (id int not null, primary key (id)) engine InnoDB;
insert into t1 values (1), (2);
insert into t2 values (1), (2);
create table t1 (a int not null, primary key (a)) engine InnoDB;
insert into t1 values (1);
drop table t1;

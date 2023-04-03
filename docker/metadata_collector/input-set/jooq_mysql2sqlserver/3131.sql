create table t1 (a int) engine MyISAM;
insert into t1 values (10);
create table t2 (a int) engine MyISAM;
create table t3 (a int) engine merge union (t1);
create table t4 (a int);
drop table t1;

truncate table t1;
truncate table t1;
truncate table t1;
truncate table t1;
create table t1 (c int not null, primary key (c)) engine MyISAM;
drop table t1;
create table t1 (a int, b int);
insert into t1 values (@var1, 0), (@var1, 0);
update t1 set b = 2 where a = 0;

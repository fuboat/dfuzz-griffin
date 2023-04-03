create table t1 (a int not null, b int, primary key (a));
exec sp_rename t1, t2;
drop table t2;

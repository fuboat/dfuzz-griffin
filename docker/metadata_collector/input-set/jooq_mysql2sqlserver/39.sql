create table t (a int identity(1, 1) not null) engine InnoDB;
create table [x..d] (a int not null, b int, primary key (a)) engine InnoDB;
create table t1 (a int identity(1, 1) not null) engine InnoDB;
insert into t1 values (1), (2), (3);
exec sp_rename t, u;
exec sp_rename u, v;
drop table v;
drop table [x..d];
drop table t1;

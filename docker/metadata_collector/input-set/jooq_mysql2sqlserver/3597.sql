create global temporary table t1_tmp1 (a int);
create table t2 (i1 int identity(1, 1) not null, primary key (i1)) engine innodb;
create table t3 (i1 int identity(1, 1) not null, primary key (i1));
create trigger tr1 on t2 after delete as for each row begin  insert into t3 default values; end;;

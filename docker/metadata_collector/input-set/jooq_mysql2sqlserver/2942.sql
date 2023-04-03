create table t1 (a int) engine MyISAM;
create table t2 (b varchar(64)) engine MyISAM;
create trigger tr1 on t1 for insert as for each row begin  insert into t2 select TABLE_NAME from INFORMATION_SCHEMA.PARTITIONS where TABLE_SCHEMA = 'test'; end;;
insert into t1 values (1);

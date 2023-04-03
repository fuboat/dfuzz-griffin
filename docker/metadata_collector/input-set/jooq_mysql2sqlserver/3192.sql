create table t4 (id bigint identity(1, 1) not null, name varchar(15) not null default '', number varchar(35) not null default 'default', primary key (id), constraint unique_rec unique (name, number)) engine InnoDB;
select * from t4;
select * from t4;
rollback;
rollback;
begin try drop table mysqltest1.tmp2 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table t2 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table t3 end try begin catch if error_number() != 3701 throw; end catch;
create table t2 (id int identity(1, 1) not null, b int default null, primary key (id)) engine InnoDB;

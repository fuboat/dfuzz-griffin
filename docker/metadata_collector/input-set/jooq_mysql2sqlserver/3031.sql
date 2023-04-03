begin try drop database test1 end try begin catch if error_number() != 2714 throw; end catch;
create table [t1] ([id] bigint identity(1, 1) not null, [fname] varchar(100) default null, primary key ([id])) engine MyISAM default charset latin1 auto_increment 2;
insert into [t1] values (1, 'blablabla');
create table [t2] ([id] int identity(1, 1) not null, [comment] varchar(255) not null default '', primary key ([id])) engine MyISAM auto_increment 3;
insert into [t2] values (1, 'testtest 1');
insert into [t2] values (2, 'test 2');
insert into t1 (fname) values ('test');
truncate table [t1];
select * from t1;

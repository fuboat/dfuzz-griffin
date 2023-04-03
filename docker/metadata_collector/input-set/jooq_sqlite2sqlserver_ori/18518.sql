create table t1 (a int not null, b char(1), c char(2), d ANY, primary key (a));
insert into t1 values (3, 'C', 'cc', 1.0);
insert into t1 values (13, 'M', 'cc', null);
create table t2 (a text, b int);
insert into t2 values ('A', null);
insert into t2 values ('B', null);
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a int not null, b char(1), c char(2), d ANY, primary key (a));
insert into t1 values (10, 'J', 'cc', null), (11, 'K', 'cc', 'xyz'), (13, 'M', 'cc', null);

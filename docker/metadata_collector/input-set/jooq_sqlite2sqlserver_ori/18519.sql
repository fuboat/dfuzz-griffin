begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a int not null, b char(1), c char(2), d ANY, primary key (a));
insert into t1 values (1, 'A', 'aa', cast(2.5 as numeric)), (2, 'B', 'bb', cast(3.75 as numeric)), (3, 'C', 'cc', cast(1.0 as numeric)), (4, 'D', 'cc', cast(8.25 as numeric)), (5, 'E', 'bb', cast(6.5 as numeric)), (6, 'F', 'aa', cast(6.5 as numeric)), (7, 'G', 'aa', cast(6.0 as numeric)), (8, 'H', 'bb', cast(9.0 as numeric)), (9, 'I', 'aa', cast(3.75 as numeric)), (10, 'J', 'cc', null), (11, 'K', 'cc', 'xyz'), (12, 'L', 'cc', 'xyZ'), (13, 'M', 'cc', null);
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a other, b other, c other);
insert into t1 values ('BB', 'aa', 399);

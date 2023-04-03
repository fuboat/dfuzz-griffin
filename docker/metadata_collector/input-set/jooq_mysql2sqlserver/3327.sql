begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (i int);
insert into t1 values (1);
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (i int);
insert into t1 values (1);
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;

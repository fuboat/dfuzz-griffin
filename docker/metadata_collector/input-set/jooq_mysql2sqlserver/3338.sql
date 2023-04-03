insert into t1 values (1, 1), (2, 2);
insert into t1 values (3, newid()), (4, newid());
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;

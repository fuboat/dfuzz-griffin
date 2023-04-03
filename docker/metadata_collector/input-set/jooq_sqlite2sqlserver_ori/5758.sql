begin try drop table t4 end try begin catch if error_number() != 3701 throw; end catch;

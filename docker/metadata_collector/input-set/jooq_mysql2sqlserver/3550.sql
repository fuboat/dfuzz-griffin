begin try select '123', 2 into t3 end try begin catch if error_number() != 2714 throw; end catch;

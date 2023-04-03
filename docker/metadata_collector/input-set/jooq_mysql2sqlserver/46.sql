begin try drop table tp1 end try begin catch if error_number() != 3701 throw; end catch;

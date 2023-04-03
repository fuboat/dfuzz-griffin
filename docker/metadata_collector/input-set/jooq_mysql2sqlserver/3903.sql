begin try drop database db1 end try begin catch if error_number() != 2714 throw; end catch;

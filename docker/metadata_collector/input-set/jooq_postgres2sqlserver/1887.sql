begin try drop database [regression] end try begin catch if error_number() != 2714 throw; end catch;

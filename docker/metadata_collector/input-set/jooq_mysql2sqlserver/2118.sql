begin try drop database db_datadict end try begin catch if error_number() != 2714 throw; end catch;

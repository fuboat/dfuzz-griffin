begin try drop view q end try begin catch if error_number() != 3701 throw; end catch;

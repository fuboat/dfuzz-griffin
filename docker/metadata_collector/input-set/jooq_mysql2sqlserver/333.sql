begin try drop table [table5] end try begin catch if error_number() != 3701 throw; end catch;
drop table [table5];

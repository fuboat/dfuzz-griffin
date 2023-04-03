begin try drop table test.t2 end try begin catch if error_number() != 3701 throw; end catch;

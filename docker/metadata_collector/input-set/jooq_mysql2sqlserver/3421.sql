begin try drop table test.t1 end try begin catch if error_number() != 3701 throw; end catch;
begin transaction;
save transaction t1_save;
rollback transaction t1_save;
commit;

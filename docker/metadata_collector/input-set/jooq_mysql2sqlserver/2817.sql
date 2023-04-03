begin try drop table mysql.password_reuse_check_history end try begin catch if error_number() != 3701 throw; end catch;

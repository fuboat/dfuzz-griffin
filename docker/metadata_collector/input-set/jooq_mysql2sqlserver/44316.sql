begin try drop table test_stmt_close end try begin catch if error_number() != 3701 throw; end catch;
create table test_stmt_close (id int);

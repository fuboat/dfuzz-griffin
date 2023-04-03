create global temporary table t1 (a int);
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;

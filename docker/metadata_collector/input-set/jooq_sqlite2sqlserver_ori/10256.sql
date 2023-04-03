begin try drop table t0 end try begin catch if error_number() != 3701 throw; end catch;
create table t0 (t other);

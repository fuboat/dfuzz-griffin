begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t2 (x other);
begin try drop index i2 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop view v1 end try begin catch if error_number() != 3701 throw; end catch;
drop trigger if exists tr1;

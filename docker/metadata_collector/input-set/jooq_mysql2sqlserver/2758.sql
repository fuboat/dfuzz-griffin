begin try drop table t_100 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table t_1000 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table tp end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table tsp end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table t_empty end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table t_null end try begin catch if error_number() != 3701 throw; end catch;

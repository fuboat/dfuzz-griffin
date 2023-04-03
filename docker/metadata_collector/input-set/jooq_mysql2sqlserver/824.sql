begin try drop table federated.t1 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table federated.t2 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table federated.t1 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table federated.t2 end try begin catch if error_number() != 3701 throw; end catch;
select @var;
begin transaction;
commit;

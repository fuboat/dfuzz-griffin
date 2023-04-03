select @@SESSION.UPDATABLE_VIEWS_WITH_LIMIT;
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;

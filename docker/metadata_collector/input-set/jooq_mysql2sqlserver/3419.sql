begin try drop table t2 end try begin catch if error_number() != 3701 throw; end catch;
drop procedure if exists p1;
drop procedure if exists p2;
commit;

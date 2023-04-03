drop procedure if exists test.p1;
drop procedure if exists test.p2;
begin try drop table test.t1 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table test.t2 end try begin catch if error_number() != 3701 throw; end catch;
begin transaction;
begin transaction;

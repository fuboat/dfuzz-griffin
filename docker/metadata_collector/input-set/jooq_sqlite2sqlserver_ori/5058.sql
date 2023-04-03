create table t1 (x UNIQUE);
create table t2 (y other);
rollback;
begin try drop table D end try begin catch if error_number() != 3701 throw; end catch;

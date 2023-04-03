select * from sqlite_master;
begin try drop table t7 end try begin catch if error_number() != 3701 throw; end catch;
create table t7 (c other, d other);
begin try drop index i5 end try begin catch if error_number() != 3701 throw; end catch;
create index i5 on t7(c);
drop trigger if exists tr3;

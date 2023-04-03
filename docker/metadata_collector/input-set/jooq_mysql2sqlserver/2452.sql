create table t2 (a int);
create table t3 (a int) engine innodb;
begin try drop table t2 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table t3 end try begin catch if error_number() != 3701 throw; end catch;

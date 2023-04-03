begin try drop table t2 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a numeric not null);
create table t2 (a char(255) not null);
drop table t1;
drop table t2;

drop table t1;
create database test;
use test;
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
drop database test;
create database test;
use test;

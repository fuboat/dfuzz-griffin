begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (f1 int);
insert into t1 values (1);
drop table t1;
begin try drop database mysqltest_user_test_database end try begin catch if error_number() != 2714 throw; end catch;
create database mysqltest_user_test_database;

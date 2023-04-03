create database mysqltest;
use mysqltest;
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop database mysqltest end try begin catch if error_number() != 2714 throw; end catch;

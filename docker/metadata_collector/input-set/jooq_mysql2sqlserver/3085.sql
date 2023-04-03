begin try drop database mysqltest end try begin catch if error_number() != 2714 throw; end catch;
begin try create database mysqltest end try begin catch if error_number() != 1801 throw; end catch;
use mysqltest;
begin try create table t (c1 int) end try begin catch if error_number() != 2714 throw; end catch;
begin try select * into t2 from t end try begin catch if error_number() != 2714 throw; end catch;
begin try create database mysqltest end try begin catch if error_number() != 1801 throw; end catch;
use mysqltest;
begin try create table t (c1 int) end try begin catch if error_number() != 2714 throw; end catch;
begin try drop database mysqltest end try begin catch if error_number() != 2714 throw; end catch;

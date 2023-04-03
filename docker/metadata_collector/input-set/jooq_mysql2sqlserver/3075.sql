create database db1;
begin try create database db1 end try begin catch if error_number() != 1801 throw; end catch;
begin try create database db3 end try begin catch if error_number() != 1801 throw; end catch;
drop database db1;
begin try drop database db3 end try begin catch if error_number() != 2714 throw; end catch;

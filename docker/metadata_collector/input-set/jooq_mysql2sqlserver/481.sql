begin try create database d2 end try begin catch if error_number() != 1801 throw; end catch;
use d2;
drop database d2;
begin try drop database d2 end try begin catch if error_number() != 2714 throw; end catch;
create schema d2;
begin try  exec ('create schema d2') end try begin catch if error_number() != 2714 and error_number() != 2759 throw; end catch;
use d2;
drop schema d2;
begin try drop schema d2 end try begin catch if error_number() != 15151 throw; end catch;

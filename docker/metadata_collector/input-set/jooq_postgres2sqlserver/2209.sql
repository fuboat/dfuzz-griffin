create schema foo;
begin try  exec ('create schema bar') end try begin catch if error_number() != 2714 and error_number() != 2759 throw; end catch;
create schema baz;
begin try  exec ('create schema baz') end try begin catch if error_number() != 2714 and error_number() != 2759 throw; end catch;
create schema element_test;
create table foo (id int);
create view bar as select * from foo;

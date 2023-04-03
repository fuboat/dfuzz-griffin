create procedure pc as begin  update tt_2 set ddl_case = ddl_case where ddl_case = NEW.ddl_case; end;;
drop procedure pc;
create global temporary table tt_xx (a int);
begin try drop table new_tt_xx end try begin catch if error_number() != 3701 throw; end catch;
create table tt_xx (a int);
exec sp_rename tt_xx, new_tt_xx;
truncate table new_tt_xx;
create database db;
begin try drop database db end try begin catch if error_number() != 2714 throw; end catch;

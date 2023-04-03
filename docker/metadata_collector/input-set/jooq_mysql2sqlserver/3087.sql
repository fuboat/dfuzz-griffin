begin try drop database mysqltest end try begin catch if error_number() != 2714 throw; end catch;
begin try create global temporary table tmp (c1 int) end try begin catch if error_number() != 2714 throw; end catch;
begin try create global temporary table tmp (c1 int) end try begin catch if error_number() != 2714 throw; end catch;
begin try select * into tmp2 from tmp end try begin catch if error_number() != 2714 throw; end catch;
begin try select * into tmp2 from tmp end try begin catch if error_number() != 2714 throw; end catch;
drop table tmp;
drop table tmp1;
drop table tmp2;

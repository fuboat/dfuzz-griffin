begin try drop table tmp1 end try begin catch if error_number() != 3701 throw; end catch;
create global temporary table t1 (a int);
create global temporary table tmp3 (a int);
drop table tmp3;

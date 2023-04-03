begin try create table t1 (a other, b other) end try begin catch if error_number() != 2714 throw; end catch;
begin try select * into t2 from t1 end try begin catch if error_number() != 2714 throw; end catch;
begin try create index i1 on t1(a, b) end try begin catch if error_number() != 2714 and error_number() != 1913 throw; end catch;
begin try exec sp_executesql N' create view v1 as select * from t1 '; end try begin catch if error_number() != 2714 throw; end catch;

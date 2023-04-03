insert into t2 select replicate('z', 100);
insert into t2 select * from t2;
insert into t2 select * from t2;
insert into t2 select * from t2;
insert into t2 select * from t2;
insert into t2 select * from t2;
insert into t2 select * from t2;
begin try select * into t1 from t2 end try begin catch if error_number() != 2714 throw; end catch;

begin try drop view v1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (i int);
create table t2 (i int);
create view v1 as select * from t1;
select * from t2;
select * from t2;
drop view v1;

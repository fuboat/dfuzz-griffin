begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a datetime2, b datetime2, c date);
insert into t1 values ('2005-11-14 01:01:01', '2005-11-14 01:01:02', '2005-11-14');
select * from t1;

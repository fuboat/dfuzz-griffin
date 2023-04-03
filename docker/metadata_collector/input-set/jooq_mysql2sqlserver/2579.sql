select @@global.myisam_data_pointer_size;
select @@global.myisam_data_pointer_size;
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a int);
select count(*) from t1;
select count(*) from t1;
drop table t1;

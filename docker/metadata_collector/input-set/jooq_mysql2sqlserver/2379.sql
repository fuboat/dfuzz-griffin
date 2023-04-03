begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (st varchar(100));
insert into t1 values ([Fake string]);
drop table t1;

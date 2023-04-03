create table t1 (x TEXT);
update sqlite_master set sql = 'CREATE table t(d CHECK(T(#0)';
create table t2 (y TEXT);
rollback;
begin try drop table t3 end try begin catch if error_number() != 3701 throw; end catch;

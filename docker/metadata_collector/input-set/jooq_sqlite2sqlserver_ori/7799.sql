create table t1 (x other);
update sqlite_master set sql = 'CREATE table t(d CHECK(T(#0)';
create table t2 (y other);
rollback;
begin try drop table t3 end try begin catch if error_number() != 3701 throw; end catch;

create table t0 (a TEXT, b TEXT);
create index t on t0(a);
update sqlite_master set sql = 'CREATE TABLE a.b(a UNIQUE';
create table t1 (x TEXT);
rollback;
begin try drop table t99 end try begin catch if error_number() != 3701 throw; end catch;

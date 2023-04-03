begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (id int);
drop table t1;
select TABLE_NAME from information_schema.TABLES where (TABLE_SCHEMA = 'not_exists' and TABLE_NAME = 'not_exists');
commit;

begin try create database client_test_db end try begin catch if error_number() != 1801 throw; end catch;
use client_test_db;
select case when (support = 'YES' or support = 'DEFAULT' or support = 'ENABLED') then 1 when not (support = 'YES' or support = 'DEFAULT' or support = 'ENABLED') then 0 end [TRUE] from information_schema.engines where engine = 'innodb';
begin try drop table client_test_db.bug19894382 end try begin catch if error_number() != 3701 throw; end catch;
create table client_test_db.bug19894382 (f1 char(64), f2 time, f3 datetime2 null, f4 datetime2, f5 time(3), f6 datetime2(3) null, f7 datetime2(3));
commit;

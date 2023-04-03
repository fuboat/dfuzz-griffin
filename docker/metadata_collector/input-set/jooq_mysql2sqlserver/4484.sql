begin try create database client_test_db end try begin catch if error_number() != 1801 throw; end catch;
use client_test_db;
select case when (support = 'YES' or support = 'DEFAULT' or support = 'ENABLED') then 1 when not (support = 'YES' or support = 'DEFAULT' or support = 'ENABLED') then 0 end [TRUE] from information_schema.engines where engine = 'innodb';
use client_test_db;

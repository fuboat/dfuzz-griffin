select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't0' and TABLE_SCHEMA = 'db1_basic');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't2' and TABLE_SCHEMA = 'db1_basic');

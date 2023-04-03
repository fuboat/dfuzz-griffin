select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't1' and TABLE_SCHEMA = 'db1_extended');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't2' and TABLE_SCHEMA = 'db1_extended');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't3' and TABLE_SCHEMA = 'db1_extended');

select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 's1' and TABLE_SCHEMA = 'test');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 's2' and TABLE_SCHEMA = 'test');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't1' and TABLE_SCHEMA = 'test');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 'v1' and TABLE_SCHEMA = 'test');

select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't1' and TABLE_SCHEMA = 'bug21644479_zlib');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't2' and TABLE_SCHEMA = 'bug21644479_zlib');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't3' and TABLE_SCHEMA = 'bug21644479_zlib');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't4' and TABLE_SCHEMA = 'bug21644479_zlib');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't5' and TABLE_SCHEMA = 'bug21644479_zlib');

select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't1' and TABLE_SCHEMA = 'bug22505474');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 'v 1' and TABLE_SCHEMA = 'bug22505474');

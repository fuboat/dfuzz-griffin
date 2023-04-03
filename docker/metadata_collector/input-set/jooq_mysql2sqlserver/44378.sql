select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 'test1' and TABLE_SCHEMA = 'bug23072245');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 'test2' and TABLE_SCHEMA = 'bug23072245');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 'test3' and TABLE_SCHEMA = 'bug23072245');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 'test4' and TABLE_SCHEMA = 'bug23072245');

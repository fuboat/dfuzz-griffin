select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't' and TABLE_SCHEMA = 'db23721446');

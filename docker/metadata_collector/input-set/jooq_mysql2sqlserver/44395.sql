select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't_eucjpms' and TABLE_SCHEMA = 'db1_std_csets');

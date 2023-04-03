select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't_koi8r' and TABLE_SCHEMA = 'db1_charset');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't_latin1' and TABLE_SCHEMA = 'db1_charset');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 't_utf8' and TABLE_SCHEMA = 'db1_charset');

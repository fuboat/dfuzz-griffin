select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_charset' and TABLE_NAME = 't_latin1') order by ORDINAL_POSITION;
select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_charset' and TABLE_NAME = 't_utf8') order by ORDINAL_POSITION;

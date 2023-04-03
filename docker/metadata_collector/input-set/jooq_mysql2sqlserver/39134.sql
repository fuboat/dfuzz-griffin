select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_charset' and TABLE_NAME = 't_allcharsets') order by ORDINAL_POSITION;

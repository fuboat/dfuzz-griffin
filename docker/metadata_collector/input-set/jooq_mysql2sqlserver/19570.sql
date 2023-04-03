select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_utf8_csets' and TABLE_NAME = 't_utf8') order by ORDINAL_POSITION;

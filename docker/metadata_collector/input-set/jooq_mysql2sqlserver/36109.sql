select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db2_extended' and TABLE_NAME = 't1') order by ORDINAL_POSITION;

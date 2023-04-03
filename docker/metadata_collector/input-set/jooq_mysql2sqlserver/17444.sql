select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_extended' and TABLE_NAME = 't1') order by ORDINAL_POSITION;
select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_extended' and TABLE_NAME = 't2') order by ORDINAL_POSITION;

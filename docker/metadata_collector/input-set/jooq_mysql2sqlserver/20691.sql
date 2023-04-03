select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_1gb' and TABLE_NAME = 'nation') order by ORDINAL_POSITION;
select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_1gb' and TABLE_NAME = 'region') order by ORDINAL_POSITION;
select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_1gb' and TABLE_NAME = 'supplier') order by ORDINAL_POSITION;

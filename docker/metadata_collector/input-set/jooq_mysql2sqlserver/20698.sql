select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_1gb' and TABLE_NAME = 'lineitem') order by ORDINAL_POSITION;
select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_1gb' and TABLE_NAME = 'part') order by ORDINAL_POSITION;

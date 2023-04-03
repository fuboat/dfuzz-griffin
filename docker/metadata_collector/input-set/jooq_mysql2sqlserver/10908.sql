select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_std_csets' and TABLE_NAME = 't_cp932') order by ORDINAL_POSITION;

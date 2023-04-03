select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_std_csets' and TABLE_NAME = 't_gb18030') order by ORDINAL_POSITION;

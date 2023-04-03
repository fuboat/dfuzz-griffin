select [COLUMN_NAME], [EXTRA] from [INFORMATION_SCHEMA].[COLUMNS] where (TABLE_SCHEMA = 'db1_std_csets' and TABLE_NAME = 't_euckr') order by ORDINAL_POSITION;

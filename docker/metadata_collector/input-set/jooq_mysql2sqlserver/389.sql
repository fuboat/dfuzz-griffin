select case when DATA_LENGTH < 100 then 1 when not (DATA_LENGTH < 100) then 0 end c from INFORMATION_SCHEMA.TABLES where (TABLE_NAME = 't1' and TABLE_SCHEMA = 'test');

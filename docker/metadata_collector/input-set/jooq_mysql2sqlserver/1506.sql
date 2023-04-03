select lower(TABLE_NAME), TABLE_TYPE, ENGINE from information_schema.tables where TABLE_SCHEMA = 'performance_schema' order by table_name;
select lower(TABLE_NAME), VERSION, ROW_FORMAT from information_schema.tables where TABLE_SCHEMA = 'performance_schema' order by table_name;
select lower(TABLE_NAME), DATA_LENGTH, MAX_DATA_LENGTH from information_schema.tables where TABLE_SCHEMA = 'performance_schema' order by table_name;
select lower(TABLE_NAME), INDEX_LENGTH, DATA_FREE, AUTO_INCREMENT from information_schema.tables where TABLE_SCHEMA = 'performance_schema' order by table_name;
select lower(TABLE_NAME), CREATE_TIME, UPDATE_TIME, CHECK_TIME from information_schema.tables where TABLE_SCHEMA = 'performance_schema' order by table_name;
select lower(TABLE_NAME), TABLE_COLLATION, CHECKSUM from information_schema.tables where TABLE_SCHEMA = 'performance_schema' order by table_name;
select lower(TABLE_NAME), CREATE_OPTIONS from information_schema.tables where TABLE_SCHEMA = 'performance_schema' order by table_name;
select lower(TABLE_NAME), TABLE_COMMENT from information_schema.tables where TABLE_SCHEMA = 'performance_schema' order by table_name;

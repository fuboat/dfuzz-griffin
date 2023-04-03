begin try drop database db1 end try begin catch if error_number() != 2714 throw; end catch;
select COUNT_STAR, OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME from performance_schema.table_io_waits_summary_by_index_usage where OBJECT_SCHEMA = 'db1' order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME;
select COUNT_STAR, OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME from performance_schema.table_io_waits_summary_by_table where OBJECT_SCHEMA = 'db1' order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME;
select COUNT_STAR, OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME from performance_schema.table_io_waits_summary_by_index_usage where OBJECT_SCHEMA = 'db1' order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME;
update performance_schema.setup_objects set ENABLED = 'YES' where (OBJECT_TYPE = 'TABLE' and OBJECT_SCHEMA = [%]);

begin try drop database db1 end try begin catch if error_number() != 2714 throw; end catch;
select COUNT_STAR from performance_schema.table_lock_waits_summary_by_table where (OBJECT_SCHEMA = 'db1' and OBJECT_NAME = 't1');

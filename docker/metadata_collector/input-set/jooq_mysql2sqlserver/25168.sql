select count(*) from performance_schema.global_variables where (VARIABLE_NAME = 'THREAD_HANDLING' and VARIABLE_VALUE = 'loaded-dynamically');
select iif(@@lower_case_table_names > 0, '0', 'ER_BAD_FIELD_ERROR');

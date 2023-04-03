update performance_schema.setup_objects set enabled = 'YES' where (object_type = 'TABLE' and object_schema = 'mysql');

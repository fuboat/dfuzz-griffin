select * from performance_schema.session_connect_attrs where (ATTR_NAME = 'FOO' or ATTR_VALUE = 'BAR');

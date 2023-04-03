update sqlite_master set sql = 'CREATE TABLE t1(a, b DEFAULT ''123'', c INTEGER DEFAULT ''123'')' where (name = 't1' and type = 'table');

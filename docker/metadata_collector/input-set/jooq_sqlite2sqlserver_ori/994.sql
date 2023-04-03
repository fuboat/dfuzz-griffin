update sqlite_master set sql = 'CREATE TABLE t1(a, b DEFAULT -123.0, c VARCHAR(10) default 5)' where (name = 't1' and type = 'table');

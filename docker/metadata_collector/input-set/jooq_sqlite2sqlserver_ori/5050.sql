update sqlite_master set name = 'a3', sql = ('CREATE INDEX a3' + substring(sql, 16, 10000)) where type = 'index';

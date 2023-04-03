create table t1 (x UNIQUE);
update sqlite_master set sql = 'CREATE TABLE IF not EXISTS t(c)';
create table t2 (x other);
rollback;

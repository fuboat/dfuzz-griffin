create table t1 (a other, b other, c other);
create index i1 on t1(a, b);
update sqlite_master set name = null, sql = null where name = 'i1';

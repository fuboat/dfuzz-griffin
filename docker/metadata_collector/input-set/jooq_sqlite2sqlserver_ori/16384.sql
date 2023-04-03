create table t1 (a other, b other);
create index t1a on t1(a);
insert into t1 values (1, 1), (2, 2), (3, 3), (2, 4), (null, 5), (null, 6);
update sqlite_master set sql = 'CREATE UNIQUE INDEX t1a ON t1(a)' where name = 't1a';
update sqlite_master set sql = 'CREATE TABLE t1(a NOT NULL,b)' where name = 't1';
exec sp_rename t1, t1x;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

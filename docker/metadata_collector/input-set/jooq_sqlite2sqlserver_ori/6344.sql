create table t1 (a other, b other, c other);
create index t1a on t1(a);
create index t1bc on t1(b, c);
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

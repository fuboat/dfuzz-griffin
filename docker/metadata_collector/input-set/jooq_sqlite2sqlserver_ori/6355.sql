create table t1 (a other, b other, c other);
create table t2 (x other);
create table log_entry (col1 other);
select sql from sqlite_master;
exec sp_rename log_entry, newname;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master;

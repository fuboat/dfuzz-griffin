create table t1 (a TEXT, b TEXT, c TEXT);
create table t2 (x TEXT);
create table log_entry (col1 TEXT);
select sql from sqlite_master;
exec sp_rename log_entry, newname;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master;

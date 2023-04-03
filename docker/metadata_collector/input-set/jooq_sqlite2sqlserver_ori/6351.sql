create table log_entry (col1 other, y other);
create index i1 on log_entry(col1);
select sql from sqlite_master;
exec sp_rename log_entry, newname;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master;

create table log_entry (col1 other);
create view ttt as with xyz(x) as (select col1 from log_entry) select x from xyz;
select sql from sqlite_master;
exec sp_rename log_entry, newname;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master;

create table t1 (a other, b other);
create table t2 (a other, b other);
update sqlite_master set rootpage = 5 where tbl_name = 't1';
exec sp_rename t1, x1;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

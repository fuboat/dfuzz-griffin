create table t1 (a TEXT, b TEXT);
create table t2 (a TEXT, b TEXT);
update sqlite_master set rootpage = 5 where tbl_name = 't1';
exec sp_rename t1, x1;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

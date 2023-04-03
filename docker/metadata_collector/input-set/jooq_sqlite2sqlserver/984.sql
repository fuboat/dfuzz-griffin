create global temporary table mask (a TEXT, b TEXT, c TEXT);
select * from [temp].sqlite_master where (tbl_name = 'mask' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'mask' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

create global temporary table x (y TEXT);
select * from [temp].sqlite_master where (tbl_name = 'x' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'x' and type <> 'trigger') order by rowid;

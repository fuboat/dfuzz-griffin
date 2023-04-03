create global temporary table x (y other);
select * from [temp].sqlite_master where (tbl_name = 'x' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'x' and type <> 'trigger') order by rowid;

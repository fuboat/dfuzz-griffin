create global temporary table t (l other);
select * from [temp].sqlite_master where (tbl_name = 't' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't' and type <> 'trigger') order by rowid;

create global temporary table tt1 (a other, b other);
select * from [temp].sqlite_master where (tbl_name = 'tt1' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tt1' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'tr1') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'tr1') order by rowid;
select * from tt1;

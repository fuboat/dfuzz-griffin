create table temp.tt (a other, b other);
select * from [temp].sqlite_master where (tbl_name = 'tt' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tt' and type <> 'trigger') order by rowid;

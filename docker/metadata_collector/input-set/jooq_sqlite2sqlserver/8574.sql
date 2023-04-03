create table temp.tt (a TEXT, b TEXT);
select * from [temp].sqlite_master where (tbl_name = 'tt' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tt' and type <> 'trigger') order by rowid;

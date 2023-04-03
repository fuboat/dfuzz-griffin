create table t1 (x TEXT);
create global temporary table t2 (y TEXT);
select * from [temp].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;

create table t1 (x other);
create global temporary table t2 (y other);
select * from [temp].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;

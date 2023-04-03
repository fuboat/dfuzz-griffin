create table t1 (x other);
select * from [temp].sqlite_master where (type = 'trigger' and name = 'tr1') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'tr1') order by rowid;
create global temporary table t1 (x other);
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;

create global temporary table t1 (a other, b other);
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
create index i1 on t1(a, b);
select * from [temp].sqlite_master where (name = 'i1' and type = 'index') order by rowid;
select * from [temp].sqlite_master where (name = 'i1' and type = 'index') order by rowid;

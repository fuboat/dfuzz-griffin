select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master order by rowid;
create table t (a other, b other);
select * from [vacuum_db].sqlite_master where (tbl_name = 't' and type <> 'trigger') order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't' and type <> 'trigger') order by rowid;

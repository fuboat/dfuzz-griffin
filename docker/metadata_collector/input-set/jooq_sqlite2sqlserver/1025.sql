create index i4 on t4(a);
insert into t4 values ('one'), ('two'), ('three');
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't4' and type <> 'trigger') order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't4' and type <> 'trigger') order by rowid;
select * from [vacuum_db].sqlite_master where (name = 'i4' and type = 'index') order by rowid;
select * from [vacuum_db].sqlite_master where (name = 'i4' and type = 'index') order by rowid;

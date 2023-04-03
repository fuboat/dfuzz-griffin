create table t1 (x other);
delete from t1;
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;

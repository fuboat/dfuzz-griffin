create table t1 (a other);
insert into t1 values (19);
create index t1a on t1(a);
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [vacuum_db].sqlite_master where (name = 't1a' and type = 'index') order by rowid;
select * from [vacuum_db].sqlite_master where (name = 't1a' and type = 'index') order by rowid;

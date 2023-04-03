create table t1 (a other, b other);
insert into t1 values (1, 2);
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;

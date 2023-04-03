select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master order by rowid;
create table t1 (a int not null, b UNIQUE, c other, primary key (a));
select * from [vacuum_db].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;

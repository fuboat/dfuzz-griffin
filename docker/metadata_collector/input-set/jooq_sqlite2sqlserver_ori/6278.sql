create table t8 (a other, b other);
insert into t8 values ('a', 'b');
insert into t8 values ('c', 'd');
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't8' and type <> 'trigger') order by rowid;
select * from [vacuum_db].sqlite_master where (tbl_name = 't8' and type <> 'trigger') order by rowid;

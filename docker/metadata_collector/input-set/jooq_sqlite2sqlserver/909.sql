create table t1 (a TEXT, b TEXT, c TEXT);
insert into t1 values ('a', 'b', 'c');
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't3' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't3' and type <> 'trigger') order by rowid;

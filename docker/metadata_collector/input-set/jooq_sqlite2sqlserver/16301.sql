create table t4 (a TEXT, b TEXT, c TEXT);
insert into t4 values (1, 2, 3);
select * from t4;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
create table aux.t1 (a TEXT, b TEXT, c TEXT);
select * from [aux].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;

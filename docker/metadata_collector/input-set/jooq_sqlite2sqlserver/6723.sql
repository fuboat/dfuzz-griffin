create table t1 (a TEXT, b TEXT, c TEXT);
insert into t1 values (1, 2, 3);
select * from [aux2].sqlite_master order by rowid;
select * from [aux2].sqlite_master order by rowid;
select * from [aux2].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [aux2].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from t1, t2;

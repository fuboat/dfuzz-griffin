select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
create table t1 (a UNIQUE, b UNIQUE);
select * from [aux].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
insert into t2 select * from t1;
commit;

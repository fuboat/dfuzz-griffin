create global temporary table t1 (a TEXT, b TEXT, c TEXT);
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
insert into t1 values ('xxx', 'yyy', 'zzz');
select * from t1;

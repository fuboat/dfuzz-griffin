create global temporary table t1 (x other);
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
insert into t1 values ('this is a test');
select * from t1;

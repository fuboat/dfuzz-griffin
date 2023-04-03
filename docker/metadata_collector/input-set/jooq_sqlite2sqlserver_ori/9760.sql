create global temporary table t2 (a other, b other);
select * from [temp].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
insert into t2 values (1, 2);
insert into t2 values (3, 4);
select * from t2;
rollback;

create table t9 (x TEXT, y TEXT);
create global temporary table t9 (x TEXT, y TEXT);
select * from [temp].sqlite_master where (tbl_name = 't9' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't9' and type <> 'trigger') order by rowid;
insert into t9 values (1, 2);
select * from t9;

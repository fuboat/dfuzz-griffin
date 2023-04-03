create table t9 (x other, y other);
create global temporary table t9 (x other, y other);
select * from [temp].sqlite_master where (tbl_name = 't9' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't9' and type <> 'trigger') order by rowid;
insert into t9 values (1, 2);
select * from t9;

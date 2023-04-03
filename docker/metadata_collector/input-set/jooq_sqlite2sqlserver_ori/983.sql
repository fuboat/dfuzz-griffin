create global temporary table t2 (x unique, y other);
select * from [temp].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
insert into t2 values (1, 2);
select * from t2;
select name from sqlite_master where type = 'table';
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
drop table t2;

create table abc (a other, b other, c other);
drop table abc;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
create table aux.abc (a other, b other, c other);
select * from [aux].sqlite_master where (tbl_name = 'abc' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 'abc' and type <> 'trigger') order by rowid;
delete from aux.abc;

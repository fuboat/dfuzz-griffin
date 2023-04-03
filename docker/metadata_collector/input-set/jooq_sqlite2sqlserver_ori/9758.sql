create global temporary table tbl2 (a other, b other);
select * from [temp].sqlite_master where (tbl_name = 'tbl2' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tbl2' and type <> 'trigger') order by rowid;
create table tbl (a other, b other);
insert into tbl values (1, 2);
select * from tbl;
create global temporary table tbl (a other, b other);
select * from [temp].sqlite_master where (tbl_name = 'tbl' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tbl' and type <> 'trigger') order by rowid;

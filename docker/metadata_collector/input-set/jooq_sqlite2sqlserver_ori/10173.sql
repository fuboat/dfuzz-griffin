create global temporary table tbl (a other, b other, c other);
select * from [temp].sqlite_master where (tbl_name = 'tbl' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tbl' and type <> 'trigger') order by rowid;
create table main.tbl (a other, b other, c other);
create index tbli on tbl(a, b, c);
insert into main.tbl select a, b, c from temp.tbl;

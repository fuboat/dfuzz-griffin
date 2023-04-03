create global temporary table tbl (a TEXT, b TEXT, c TEXT);
select * from [temp].sqlite_master where (tbl_name = 'tbl' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tbl' and type <> 'trigger') order by rowid;
create table main.tbl (a TEXT, b TEXT, c TEXT);
create index tbli on tbl(a, b, c);
insert into main.tbl select a, b, c from temp.tbl;

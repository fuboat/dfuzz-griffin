create global temporary table tmp (a other, b other, c other);
select * from [temp].sqlite_master where (tbl_name = 'tmp' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tmp' and type <> 'trigger') order by rowid;
insert into tmp values (1, 'abc', 'def');
insert into tmp values (2, 'ghi', 'jkl');
create table main.tbl (a other, b other, c other);
create index tbli on tbl(a, b, c);
insert into main.tbl select a, b, c from temp.tmp;

create table t1 (a other, b other, c other);
insert into t1 values (1, 2, 3);
create global temporary table tt (a other, b other, c other);
select * from [temp].sqlite_master where (tbl_name = 'tt' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tt' and type <> 'trigger') order by rowid;
insert into tt values (1, 2, 3);

create table t1 (a TEXT, b TEXT, c TEXT);
insert into t1 values (1, 2, 3);
create global temporary table tt (a TEXT, b TEXT, c TEXT);
select * from [temp].sqlite_master where (tbl_name = 'tt' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tt' and type <> 'trigger') order by rowid;
insert into tt values (1, 2, 3);

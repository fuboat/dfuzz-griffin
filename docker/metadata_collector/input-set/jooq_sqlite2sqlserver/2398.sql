select * from [orig].sqlite_master order by rowid;
select * from [orig].sqlite_master order by rowid;
create table t5 (x TEXT, y TEXT);
create trigger r5 on t5 after insert as begin begin select 'no-op'; end; end;;
drop trigger r5;
create global temporary table t6 (p TEXT, q TEXT, r TEXT);
select * from [temp].sqlite_master where (tbl_name = 't6' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't6' and type <> 'trigger') order by rowid;

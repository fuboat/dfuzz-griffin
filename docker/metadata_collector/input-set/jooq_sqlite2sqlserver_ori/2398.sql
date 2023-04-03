select * from [orig].sqlite_master order by rowid;
select * from [orig].sqlite_master order by rowid;
create table t5 (x other, y other);
create trigger r5 on t5 after insert as begin begin select 'no-op'; end; end;;
drop trigger r5;
create global temporary table t6 (p other, q other, r other);
select * from [temp].sqlite_master where (tbl_name = 't6' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't6' and type <> 'trigger') order by rowid;

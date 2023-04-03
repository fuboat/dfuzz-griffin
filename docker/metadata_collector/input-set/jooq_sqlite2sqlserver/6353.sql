create table t1 (a TEXT, b TEXT, c TEXT);
create table t2 (x TEXT);
create table log_entry (col1 TEXT);
create trigger tr1 on t1 after insert as begin begin insert into t2 select col1 from log_entry; end; end;;
select sql from sqlite_master;
exec sp_rename log_entry, newname;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master;

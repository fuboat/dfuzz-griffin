create table t1 (a other, b other, c other);
create view v1 as select * from t1;
create trigger xyz on t1 after insert as begin begin select a, b from v1; end; end;;
exec sp_rename t1, tt1;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

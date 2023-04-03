create table abc (a other, b other, c other);
create table def (a other, b other, c other);
rollback;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;

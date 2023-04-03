create table abc (a TEXT, b TEXT, c TEXT);
create table def (a TEXT, b TEXT, c TEXT);
rollback;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;

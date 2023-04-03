create table t1 (x other);
select * from [temp].sqlite_master where (type = 'trigger' and name = 'tr1') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'tr1') order by rowid;
select * from sqlite_master;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from temp.sqlite_master;

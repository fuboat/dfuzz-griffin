create table t1 (a TEXT, b TEXT, c TEXT, d TEXT, e TEXT, f TEXT);
create table t2 (a TEXT, b TEXT, c TEXT);
create index t1abc on t1(a, b, (c + d + e));
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

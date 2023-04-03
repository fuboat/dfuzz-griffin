create table t0 (c0 int not null, primary key (c0));
exec sp_rename 't0.c0', c1, 'COLUMN';
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master;

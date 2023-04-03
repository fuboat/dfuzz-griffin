create index i1 on t1('a');
insert into t1 values (1, 2), (3, 4);
exec sp_rename 't1.a', x, 'COLUMN';
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

create table t1 (a other, b other);
create index x1 on t1(case when [c] = b then 1 when not ([c] = b) then 0 end);
insert into t1 values ('a', 'a');
insert into t1 values ('b', 'b');
insert into t1 values ('c', 'c');
exec sp_rename 't1.a', [c], 'COLUMN';
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

create table t1 (a other);
insert into t1 values (1), ('hello'), (cast(4.25 as numeric)), (null), (0x3C626C6F623E);
exec sp_rename t1, t1x;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

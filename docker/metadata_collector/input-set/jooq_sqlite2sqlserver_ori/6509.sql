create table t1 (a int, b text not null);
insert into t1 values (1, 2), ('a', 'b');
commit;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
alter table t1 add c int default 78;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from t1;

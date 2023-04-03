create table t1 (k other, v other);
create table t2_a (k other, v other);
create view t2 as select * from t2_a;
exec sp_rename t1, t1x;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
insert into t2_a values (2, 3);
insert into t1x values (98, 99);
select * from t1x;

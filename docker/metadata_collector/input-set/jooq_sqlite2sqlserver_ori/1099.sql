create table t1 (a other, b other);
create table t2 (c other, d other);
create view v2(e) as select coalesce(t2.c, t1.a) from t1, t2 where t1.b = t2.d;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master where name = 'v2';

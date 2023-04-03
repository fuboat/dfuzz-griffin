create table t1 (a other, b other, c other, d other, e other, f other);
create table t2 (a other, b other, c other);
create index t1abc on t1(a, b, (c + d + e));
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

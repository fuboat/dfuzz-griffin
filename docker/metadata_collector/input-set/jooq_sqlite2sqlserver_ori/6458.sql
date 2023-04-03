create table t1 (c other, b other not null, a other not null, primary key (b, a));
insert into t1 values (1, 2, 3), (4, 5, 6);
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from t1;

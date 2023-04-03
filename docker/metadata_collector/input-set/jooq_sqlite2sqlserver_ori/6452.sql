create table t1 (a other not null, b other, c other, primary key (((a) collate nocase), a));
insert into t1 values (1, 2, 3);
insert into t1 values (4, 5, 6);
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from t1;

create table t1 (x TEXT, y TEXT, unique (x, y));
insert into t1 values ('one', 'two');
select * from t1 where x = 'one';
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

create table t1 (x other, y int not null, z other, primary key (y));
insert into t1 values (1, 2, 3);
insert into t1 values (4, 5, 6);
insert into t1 values (7, 8, 9);
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from t1;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

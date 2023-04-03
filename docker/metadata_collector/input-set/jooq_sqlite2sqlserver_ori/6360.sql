create table t1 (a other, b other, c other);
create index t1i on t1((b + b + b + b), c) where b > 0;
insert into t1 values (1, 2, 3);
exec sp_rename 't1.b', d, 'COLUMN';
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from t1;
select sql from sqlite_master where (tbl_name = 't1' and sql <> '');

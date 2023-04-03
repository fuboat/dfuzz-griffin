select * from [temp].sqlite_master where (name = 'x1' and sql = 'CREATE VIRTUAL TABLE x1 USING zipfile(''test.zip'')') order by rowid;
select * from [temp].sqlite_master where (name = 'x1' and sql = 'CREATE VIRTUAL TABLE x1 USING zipfile(''test.zip'')') order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
commit;
commit;

select * from [temp].sqlite_master where (name = 'zz' and sql = 'CREATE VIRTUAL TABLE zz USING zipfile(''test.zip'')') order by rowid;
select * from [temp].sqlite_master where (name = 'zz' and sql = 'CREATE VIRTUAL TABLE zz USING zipfile(''test.zip'')') order by rowid;
commit;

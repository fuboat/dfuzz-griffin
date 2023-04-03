create table t1 (filename TEXT, tablename TEXT, istart TEXT, iend TEXT);
select * from [temp].sqlite_master where (name = 'v1' and sql = 'CREATE VIRTUAL TABLE v1 USING swarmvtab(
    ''SELECT * FROM t1'', ''create_database''
  )') order by rowid;
select * from [temp].sqlite_master where (name = 'v1' and sql = 'CREATE VIRTUAL TABLE v1 USING swarmvtab(
    ''SELECT * FROM t1'', ''create_database''
  )') order by rowid;
select * from (select * from t1) [alias_30307929] order by 3;

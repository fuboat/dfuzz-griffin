create table t1 (filename other, tablename other, istart other, iend other);
select * from [temp].sqlite_master where (name = 'v1' and sql = 'CREATE VIRTUAL TABLE v1 USING swarmvtab(
    ''SELECT * FROM t1'', ''create_database''
  )') order by rowid;
select * from [temp].sqlite_master where (name = 'v1' and sql = 'CREATE VIRTUAL TABLE v1 USING swarmvtab(
    ''SELECT * FROM t1'', ''create_database''
  )') order by rowid;
select * from (select * from t1) [alias_30307929] order by 3;

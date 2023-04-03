create global temporary table Table0 (Col0 int, primary key (((Col0) collate RTRIM)), foreign key (Col0) references Table0);
select * from [temp].sqlite_master where (tbl_name = 'Table0' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'Table0' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

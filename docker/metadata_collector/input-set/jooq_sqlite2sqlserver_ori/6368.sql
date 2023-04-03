create table t1 (c1 int, c2 other, primary key (((c1) collate rtrim)), unique (c2));
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

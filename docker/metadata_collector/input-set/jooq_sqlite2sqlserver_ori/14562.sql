select * from [aux1].sqlite_master order by rowid;
select * from [aux1].sqlite_master order by rowid;
create table aux1.t1 (x other);
select * from [aux1].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [aux1].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'r1') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'r1') order by rowid;
create view t1 as select *;

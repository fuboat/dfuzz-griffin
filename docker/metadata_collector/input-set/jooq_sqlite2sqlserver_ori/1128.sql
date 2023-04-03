select * from [aux1].sqlite_master order by rowid;
select * from [aux1].sqlite_master order by rowid;
create table aux1.t1 (x other, y other);
select * from [aux1].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [aux1].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
insert into aux1.t1 (x, y) values (1, 2), (3, 4);
select * from aux1.t1;

select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
create table main.t1 (a other, b other);
create table aux.t2 (x other, y other);
select * from [aux].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
insert into t1 values (1, 2);
insert into t2 values (3, 4);

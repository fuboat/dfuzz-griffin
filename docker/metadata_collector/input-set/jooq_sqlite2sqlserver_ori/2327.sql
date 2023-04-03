select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
create table t1 (a other, b other);
insert into t1 values (1, 2);
select * from [aux].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
insert into t2 values (1, 2);
insert into t1 values (3, 4);
insert into t2 values (3, 4);

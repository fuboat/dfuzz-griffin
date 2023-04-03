create table g1 (a other not null, b other not null, c other, primary key (a, b));
insert into g1 values (1, 1, 1);
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master order by rowid;
select * from [aux].sqlite_master where (tbl_name = 'g1' and type <> 'trigger') order by rowid;
select * from [aux].sqlite_master where (tbl_name = 'g1' and type <> 'trigger') order by rowid;
select * from aux.g1;
select * from g1;

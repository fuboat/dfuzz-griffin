create table abc (a other, b other, c other);
create table abc_mirror (a other, b other, c other);
select * from [temp].sqlite_master where (type = 'trigger' and name = 'BEFORE') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'BEFORE') order by rowid;
insert into abc values (1, 2, 3);
select * from abc_mirror;

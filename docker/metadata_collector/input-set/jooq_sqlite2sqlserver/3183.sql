create table abc (a TEXT, b TEXT, c TEXT);
create table abc_mirror (a TEXT, b TEXT, c TEXT);
select * from [temp].sqlite_master where (type = 'trigger' and name = 'BEFORE') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'BEFORE') order by rowid;
insert into abc values (1, 2, 3);
select * from abc_mirror;

create table x1 (one TEXT not null, two TEXT, three TEXT, primary key (one), check (three <> [xyz]), check (two <> [one]));
create index x1i on x1((one + [two] + [four])) where [five] = 1;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'AFTER') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'AFTER') order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;

select * from [shared].sqlite_master order by rowid;
select * from [shared].sqlite_master order by rowid;
create table shared.xx (a other, b other);
select * from [shared].sqlite_master where (tbl_name = 'xx' and type <> 'trigger') order by rowid;
select * from [shared].sqlite_master where (tbl_name = 'xx' and type <> 'trigger') order by rowid;
insert into xx values (55, 66);

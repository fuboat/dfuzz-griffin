commit;
select ('test2.db:' + cast(name as varchar(max))) from sqlite_master union all select ('test.db:' + cast(name as varchar(max))) from test.sqlite_master;

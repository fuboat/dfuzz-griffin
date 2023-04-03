create table t1 (a TEXT, b TEXT, c TEXT);
create table t2 (a TEXT, b TEXT, c TEXT);
update sqlite_master set rootpage = null where name = 't2';

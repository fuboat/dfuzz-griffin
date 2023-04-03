create table t1 (w other, x other, y other, z other, unique (w, x), unique (y, z));
insert into t1 values (1, 1, 1, 1);
create table t1idx (x other not null, y other, i int, primary key (x));
insert into t1idx values (10, null, 5);
update sqlite_master set rootpage = (select rootpage from sqlite_master where name = 't1idx') where type = 'index';

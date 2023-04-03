create table t1 (w TEXT, x TEXT, y TEXT, z TEXT, unique (w, x), unique (y, z));
insert into t1 values (1, 1, 1, 1);
create table t1idx (x TEXT not null, y TEXT, i int, primary key (x));
insert into t1idx values (10, null, 5);
update sqlite_master set rootpage = (select rootpage from sqlite_master where name = 't1idx') where type = 'index';

create table t1 (a TEXT, b TEXT);
create index i1 on t1(a, b);
create index i2 on t1(b, a);
insert into t1 values (1, 2);
insert into t1 values (3, 4);
insert into t1 values (5, 6);
create table saved (a TEXT, b TEXT, c TEXT, d TEXT, e TEXT);
insert into saved select * from sqlite_master where type = 'index';
delete from sqlite_master where type = 'index';

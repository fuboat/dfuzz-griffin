create table t1 (a TEXT, b TEXT, x TEXT);
create table t2 (c TEXT, d TEXT, y TEXT);
create index t1b on t1(b);
create index t2d on t2(d);
insert into sqlite_stat1 values ('t1', 't1b', '10000 500');
insert into sqlite_stat1 values ('t2', 't2d', '10000 500');

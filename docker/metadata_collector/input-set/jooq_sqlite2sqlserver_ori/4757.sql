create table t1 (a other, b other, x other);
create table t2 (c other, d other, y other);
create index t1b on t1(b);
create index t2d on t2(d);
insert into sqlite_stat1 values ('t1', 't1b', '10000 500');
insert into sqlite_stat1 values ('t2', 't2d', '10000 500');

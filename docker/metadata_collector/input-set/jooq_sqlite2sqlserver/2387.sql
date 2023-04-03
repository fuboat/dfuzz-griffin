create table sqliteDemo (a TEXT);
insert into sqliteDemo (a) values (1), (2), (3), (4), (5);
create table SQLiteDemo2 (a int identity(1, 1) not null, primary key (a));
insert into SQLiteDemo2 select * from sqliteDemo;
create table t1 (b TEXT);
insert into t1 (b) select a from sqliteDemo;
select tbl from sqlite_stat1 where idx is null order by tbl;

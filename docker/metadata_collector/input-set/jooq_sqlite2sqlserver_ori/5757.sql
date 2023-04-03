create table t1 (a other, b other, c other);
create index t1a on t1(a);
select run, sql from sqlite_stmt order by 1;
select reprep, run, SQL from sqlite_stmt where (sql like '%INSERT%' and not (busy = 1));
create index t1b on t1(b);
select count(*) from sqlite_stmt where not (busy = 1);
select count(*) from sqlite_stmt where mem > 5000;
select * from sqlite_stmt where not (busy = 1);

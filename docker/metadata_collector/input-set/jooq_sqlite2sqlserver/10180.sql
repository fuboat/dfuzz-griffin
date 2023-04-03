create table t1 (a TEXT);
create table t2 (b TEXT);
select * from sqlite_master;
drop table t2;
select name from sqlite_master order by 1;

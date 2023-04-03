create table t1 (a TEXT);
select * from sqlite_master;
drop table t1;
select name from sqlite_master order by 1;

create table t1 (a other);
create table t2 (b other);
select * from sqlite_master;
drop table t2;
select name from sqlite_master order by 1;

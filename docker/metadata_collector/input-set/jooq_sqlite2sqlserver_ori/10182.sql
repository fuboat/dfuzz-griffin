create table t1 (a other);
create index i1 on t1(a);
select * from sqlite_master;
drop index i1;
select name from sqlite_master order by 1;

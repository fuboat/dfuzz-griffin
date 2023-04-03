create table t1 (x other);
select name from sqlite_master;
create table t2 (y other);
select name from sqlite_master;
create table t3 (z other);
drop table t3;
delete from t1;
select name from sqlite_master;
select * from t2;

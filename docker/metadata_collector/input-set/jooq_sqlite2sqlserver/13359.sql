create table t1 (x TEXT);
select name from sqlite_master;
create table t2 (y TEXT);
select name from sqlite_master;
create table t3 (z TEXT);
drop table t3;
delete from t1;
select name from sqlite_master;
select * from t2;

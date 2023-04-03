create table t1 (x other);
select name from sqlite_master where type = 'table';
select name from sqlite_master where type = 'index';
create view v1 as select * from t2;
select name from sqlite_master where type = 'view';
select name from sqlite_master where type = 'trigger';

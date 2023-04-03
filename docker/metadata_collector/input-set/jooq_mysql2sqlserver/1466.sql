select count(*) from INFORMATION_SCHEMA.SCHEMATA where SCHEMA_NAME = 'ignored_db';
create database [lost+found];
use [lost+found];
create table t1 (id int);
insert into t1 values (1), (2);
select * from [lost+found].t1;
drop database [lost+found];
